import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants.dart';
import '../../models/nfc_scan.dart';
import '../../services/auth_state.dart';
import '../../services/nfc_service.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';

class NfcScanScreen extends ConsumerStatefulWidget {
  const NfcScanScreen({super.key});
  @override
  ConsumerState<NfcScanScreen> createState() => _NfcScanScreenState();
}

class _NfcScanScreenState extends ConsumerState<NfcScanScreen> {
  final nfc = NfcService();
  NfcScanResult? result;
  bool scanning = false;
  String status = 'Sẵn sàng quét thẻ';

  Future<void> start() async {
    setState(() {
      scanning = true;
      result = null;
      status = 'Đưa thẻ chip vào mặt lưng điện thoại…';
    });
    await nfc.scan(
      onResult: (r) async {
        if (!mounted) return;
        setState(() {
          result = r;
          scanning = false;
          status = 'Đã đọc xong';
        });
        try {
          await ref.read(apiProvider).saveScan(r);
        } catch (_) {}
      },
      onError: (message) {
        if (!mounted) return;
        setState(() {
          scanning = false;
          status = message;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: const VaultTopBar(title: 'Quét NFC', back: true),
        body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
            children: [
              GlassCard(
                padding: const EdgeInsets.all(28),
                color: AppColors.primary.withValues(alpha: .07),
                child: Column(children: [
                  AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      width: 190,
                      height: 190,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: scanning
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: scanning ? 3 : 1),
                          boxShadow: scanning
                              ? [
                                  BoxShadow(
                                      color: AppColors.primary
                                          .withValues(alpha: .22),
                                      blurRadius: 40,
                                      spreadRadius: 10)
                                ]
                              : []),
                      child: const Center(
                          child: Icon(Icons.contactless,
                              size: 88, color: AppColors.primary))),
                  const SizedBox(height: 24),
                  Text(status,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  const Text(
                      'Chỉ đọc dữ liệu EMV contactless công khai. Không thực hiện giao dịch thanh toán.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 22),
                  FilledButton.icon(
                      onPressed: scanning ? null : start,
                      icon: const Icon(Icons.nfc),
                      label: Text(scanning ? 'Đang quét…' : 'Bắt đầu quét')),
                ]),
              ),
              if (result != null) ...[
                const SizedBox(height: 18),
                GlassCard(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      const Text('Kết quả EMV',
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 18),
                      _row('Công nghệ', result!.technology),
                      _row('AID',
                          result!.aid.isEmpty ? 'Không xác định' : result!.aid),
                      _row(
                          'Application',
                          result!.applicationLabel.isEmpty
                              ? 'Không có'
                              : result!.applicationLabel),
                      _row(
                          'PAN',
                          result!.maskedPan.isEmpty
                              ? 'Không đọc được'
                              : result!.maskedPan),
                      _row('Hết hạn',
                          result!.expiry.isEmpty ? 'Không có' : result!.expiry),
                      const SizedBox(height: 14),
                      const Text('APDU log',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: .28),
                              borderRadius: BorderRadius.circular(12)),
                          child: SelectableText(result!.apduLog.join('\n'),
                              style: const TextStyle(
                                  fontFamily: 'monospace',
                                  fontSize: 11,
                                  color: AppColors.muted))),
                    ])),
              ],
            ]),
      );

  Widget _row(String label, String value) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(
            width: 105,
            child: Text(label, style: const TextStyle(color: AppColors.muted))),
        Expanded(
            child: Text(value,
                style: const TextStyle(fontWeight: FontWeight.w600)))
      ]));
}
