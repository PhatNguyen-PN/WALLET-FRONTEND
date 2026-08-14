import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: const VaultTopBar(title: 'Thống kê & Hạn mức'),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Chi tiêu tháng này', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8), const Text('Theo dõi ngân sách và giao dịch', style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 20),
      GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('HẠN MỨC THÁNG', style: TextStyle(color: AppColors.muted, letterSpacing: 1.2)),
        const SizedBox(height: 8), const Text('2.450.000 VND', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
        const SizedBox(height: 14), LinearProgressIndicator(value: .49, minHeight: 10, borderRadius: BorderRadius.circular(10)),
        const SizedBox(height: 10), const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Đã dùng 49%'), Text('5.000.000 VND')]),
      ])),
      const SizedBox(height: 18),
      GlassCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Phân bổ chi tiêu', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 20),
        for (final x in [('Mua sắm', .42), ('Ăn uống', .28), ('Di chuyển', .18), ('Khác', .12)]) Padding(padding: const EdgeInsets.only(bottom: 16), child: Column(children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(x.$1), Text('${(x.$2*100).round()}%')]), const SizedBox(height: 7), LinearProgressIndicator(value: x.$2, minHeight: 7, borderRadius: BorderRadius.circular(7))])),
      ])),
      const SizedBox(height: 18),
      GlassCard(color: AppColors.warning.withValues(alpha:.08), child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(Icons.warning_amber_rounded, color: AppColors.warning), SizedBox(width: 12), Expanded(child: Text('Chi tiêu cho Mua sắm đã vượt mức dự kiến 20%. Hãy cân nhắc điều chỉnh trong tuần tới.'))])),
    ]),
  );
}
