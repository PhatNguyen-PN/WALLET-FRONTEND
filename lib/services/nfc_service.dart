import 'package:flutter/foundation.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:nfc_manager/platform_tags.dart';
import '../models/nfc_scan.dart';

class NfcService {
  bool _busy = false;

  /// Kiểm tra phần cứng NFC
  Future<bool> isAvailable() async {
    return await NfcManager.instance.isAvailable();
  }

  /// Bắt đầu phiên quét đọc thẻ EMV
  Future<void> scan({
    required void Function(NfcScanResult result) onResult,
    required void Function(String message) onError,
  }) async {
    if (_busy) return;
    _busy = true;

    try {
      final available = await isAvailable();
      if (!available) {
        _busy = false;
        onError('NFC không khả dụng hoặc đang tắt trên thiết bị.');
        return;
      }

      await NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          try {
            final isoDep = IsoDep.from(tag);
            if (isoDep == null) {
              onError('Thẻ không cung cấp giao thức ISO-DEP (ISO 14443-4).');
              await NfcManager.instance.stopSession(
                errorMessage: 'Không phải thẻ ISO-DEP',
              );
              return;
            }

            final result = await _readEmv(isoDep);
            onResult(result);
            await NfcManager.instance.stopSession(
              alertMessage: 'Đã đọc xong thẻ',
            );
          } catch (e) {
            onError('Không đọc được thẻ: $e');
            await NfcManager.instance.stopSession(
              errorMessage: 'Không thể đọc thẻ',
            );
          } finally {
            _busy = false;
          }
        },
      );
    } catch (e) {
      _busy = false;
      onError('NFC session error: $e');
    }
  }

  /// Logic gửi/nhận lệnh APDU để lấy thông tin thẻ EMV
  Future<NfcScanResult> _readEmv(IsoDep iso) async {
    final log = <String>[];
    final ppse = _hex(
        [0x00, 0xA4, 0x04, 0x00, 0x0E, ...'2PAY.SYS.DDF01'.codeUnits, 0x00]);

    final ppseResp = await _transceive(iso, ppse, log);
    final aids = _extractAids(ppseResp);
    String aid = aids.isNotEmpty ? aids.first : '';
    String label = '';

    if (aid.isNotEmpty) {
      final selectAid = _selectAid(aid);
      final aidResp = await _transceive(iso, selectAid, log);
      label =
          _extractText(aidResp, 0x50) ?? _extractText(aidResp, 0x9F12) ?? '';
    }

    final all = log.join('\n');
    final maskedPan = _extractMaskedPan(all);
    final expiry = _extractExpiry(all);
    final brand = aid.startsWith('A000000003')
        ? 'VISA'
        : aid.startsWith('A000000004')
            ? 'MASTERCARD'
            : aid.startsWith('A000000065')
                ? 'JCB'
                : 'UNKNOWN';

    if (kDebugMode) debugPrint('Detected brand: $brand');

    return NfcScanResult(
      technology: 'ISO-DEP / ISO 14443-4',
      aid: aid,
      applicationLabel: label.isEmpty ? brand : label,
      maskedPan: maskedPan,
      expiry: expiry,
      apduLog: log,
    );
  }

  /// Gửi lệnh APDU qua transceive
  Future<Uint8List> _transceive(
      IsoDep iso, Uint8List apdu, List<String> log) async {
    final response = await iso.transceive(data: apdu);
    log.add('> ${_toHex(apdu)}');
    log.add('< ${_toHex(response)}');
    return response;
  }

  Uint8List _selectAid(String aid) {
    final bytes = _parseHex(aid);
    return Uint8List.fromList(
        [0x00, 0xA4, 0x04, 0x00, bytes.length, ...bytes, 0x00]);
  }

  Uint8List _hex(List<int> bytes) => Uint8List.fromList(bytes);

  String _toHex(Uint8List data) => data
      .map((e) => e.toRadixString(16).padLeft(2, '0'))
      .join(' ')
      .toUpperCase();

  Uint8List _parseHex(String text) {
    final clean = text.replaceAll(RegExp(r'[^0-9A-Fa-f]'), '');
    return Uint8List.fromList(
      List.generate(clean.length ~/ 2,
          (i) => int.parse(clean.substring(i * 2, i * 2 + 2), radix: 16)),
    );
  }

  List<String> _extractAids(Uint8List response) {
    final hex = _toHex(response).replaceAll(' ', '');
    final matches = RegExp(r'A000[0-9A-F]{10,30}').allMatches(hex);
    return matches
        .map((m) => m.group(0)!)
        .where((a) => a.length >= 10 && a.length <= 32)
        .toSet()
        .toList();
  }

  String? _extractText(Uint8List response, int tag) {
    final hex = _toHex(response).replaceAll(' ', '');
    final t =
        tag.toRadixString(16).padLeft(tag > 0xFF ? 4 : 2, '0').toUpperCase();
    final match = RegExp('$t([0-9A-F]{2})([0-9A-F]+)').firstMatch(hex);
    if (match == null) return null;
    final len = int.tryParse(match.group(1)!, radix: 16) ?? 0;
    final value = match.group(2)!;
    final slice = value.substring(0, (len * 2).clamp(0, value.length));
    try {
      return String.fromCharCodes(
        List.generate(slice.length ~/ 2,
                (i) => int.parse(slice.substring(i * 2, i * 2 + 2), radix: 16))
            .where((c) => c >= 32 && c <= 126),
      );
    } catch (_) {
      return null;
    }
  }

  String _extractMaskedPan(String log) {
    final clean = log.replaceAll(' ', '').toUpperCase();
    final match = RegExp(r'(5[0-9]{15}|4[0-9]{15}|3[0-9]{14,15}|6[0-9]{15})')
        .firstMatch(clean);
    if (match == null) return '';
    final pan = match.group(1)!;
    if (pan.length < 10) return '•••• ••••';
    return '${pan.substring(0, 6)}••••••${pan.substring(pan.length - 4)}';
  }

  String _extractExpiry(String log) {
    final clean = log.replaceAll(' ', '').toUpperCase();
    final match = RegExp(r'5F24(?:[0-9A-F]{2})?([0-9]{4})').firstMatch(clean);
    return match?.group(1) ?? '';
  }
}
