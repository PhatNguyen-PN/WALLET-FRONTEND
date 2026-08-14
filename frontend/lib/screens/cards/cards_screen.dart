import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants.dart';
import '../../models/card_model.dart';
import '../../services/auth_state.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';
import '../nfc/nfc_scan_screen.dart';

class CardsScreen extends ConsumerStatefulWidget {
  final bool autoScan;
  const CardsScreen({super.key, this.autoScan = false});
  @override ConsumerState<CardsScreen> createState() => _CardsScreenState();
}
class _CardsScreenState extends ConsumerState<CardsScreen> {
  List<PaymentCard> cards = [];
  bool loading = true;

  @override void initState() { super.initState(); _load(); if (widget.autoScan) WidgetsBinding.instance.addPostFrameCallback((_) => Navigator.push(context, MaterialPageRoute(builder: (_) => const NfcScanScreen()))); }
  Future<void> _load() async {
    try { cards = await ref.read(apiProvider).cards(); } catch (_) {}
    if (mounted) setState(() => loading = false);
  }

  @override Widget build(BuildContext context) => Scaffold(
    appBar: const VaultTopBar(title: 'Phương thức thanh toán'),
    body: RefreshIndicator(onRefresh: _load, child: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 30), children: [
      const Text('Quản lý thẻ', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6),
      const Text('Thêm thẻ Visa, Mastercard hoặc JCB bằng NFC.', style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 22),
      if (loading) const Center(child: CircularProgressIndicator()),
      for (final card in cards) _card(card),
      const SizedBox(height: 10),
      GlassCard(
        color: AppColors.primary.withValues(alpha:.06),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NfcScanScreen())).then((_) => _load()),
        child: const Column(children: [Icon(Icons.add_card, color: AppColors.primary, size: 36), SizedBox(height: 12), Text('Thêm thẻ mới', style: TextStyle(fontWeight: FontWeight.w700)), SizedBox(height: 4), Text('Đặt thẻ vào mặt lưng điện thoại để quét', style: TextStyle(color: AppColors.muted))]),
      ),
    ])),
  );

  Widget _card(PaymentCard c) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Container(width: 50, height: 34, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)), child: Center(child: Text(c.brand, style: const TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.w800)))), const Spacer(), const Icon(Icons.more_horiz)]),
      const SizedBox(height: 32),
      Text(c.maskedPan.isEmpty ? '•••• •••• •••• ••••' : c.maskedPan, style: const TextStyle(fontSize: 21, letterSpacing: 1.4)),
      const SizedBox(height: 14),
      Row(children: [Expanded(child: Text(c.applicationLabel.isEmpty ? 'Payment card' : c.applicationLabel, style: const TextStyle(color: AppColors.muted))), Text(c.expiry.isEmpty ? '••/••' : c.expiry, style: const TextStyle(fontWeight: FontWeight.w700))]),
      if (c.aid.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Text('AID  ${c.aid}', style: const TextStyle(color: AppColors.muted, fontSize: 11))),
    ])),
  );
}
