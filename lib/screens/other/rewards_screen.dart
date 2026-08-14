import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: const VaultTopBar(title: 'Điểm thưởng'),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Điểm thưởng & Hoàn tiền', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 6), const Text('Tổng quan phần thưởng tháng này', style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 20),
      GlassCard(color: AppColors.secondary.withValues(alpha:.12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('ĐIỂM KHẢ DỤNG', style: TextStyle(color: AppColors.muted, letterSpacing: 1.2)),
        const SizedBox(height: 8), const Text('2.450', style: TextStyle(fontSize: 46, fontWeight: FontWeight.w900)),
        const SizedBox(height: 16), FilledButton(onPressed: () {}, child: const Text('Đổi điểm thưởng')),
      ])),
      const SizedBox(height: 20),
      const Text('Mục tiêu tháng', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Chi tiêu hợp lệ'), Text('68%')]),
        const SizedBox(height: 14), LinearProgressIndicator(value: .68, minHeight: 9, borderRadius: BorderRadius.circular(9)),
        const SizedBox(height: 14), const Text('Còn 550.000 VND nữa để nhận huy hiệu Platinum.', style: TextStyle(color: AppColors.muted)),
      ])),
      const SizedBox(height: 20),
      const Text('Lịch sử nhận thưởng', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      for (final x in [('Hoàn tiền thanh toán', '+45.000', Icons.redeem), ('Thưởng giao dịch', '+120', Icons.bolt), ('Ưu đãi thành viên', '+300', Icons.card_giftcard)]) Padding(padding: const EdgeInsets.only(bottom: 10), child: GlassCard(padding: const EdgeInsets.all(16), child: Row(children: [CircleAvatar(backgroundColor: AppColors.primary.withValues(alpha:.12), child: Icon(x.$3, color: AppColors.primary)), const SizedBox(width: 12), Expanded(child: Text(x.$1)), Text(x.$2, style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w800))]))),
    ]),
  );
}
