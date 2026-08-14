import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: const VaultTopBar(title: 'Trung tâm hỗ trợ', back: true),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      const SizedBox(height: 20),
      const Text('Bạn cần trợ giúp?', textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8), const Text('Tìm câu trả lời về bảo mật, giao dịch và thẻ.', textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
      const SizedBox(height: 24),
      const TextField(decoration: InputDecoration(hintText: 'Tìm kiếm câu trả lời…', prefixIcon: Icon(Icons.search))),
      const SizedBox(height: 20),
      for (final x in [('Security', 'Khôi phục tài khoản, sinh trắc học và chống gian lận.', Icons.shield_outlined), ('Transactions', 'Hạn mức, thời gian xử lý và tranh chấp giao dịch.', Icons.payments_outlined), ('Cards', 'Thẻ ảo, thẻ vật lý và khóa thẻ.', Icons.credit_card_outlined)]) Padding(padding: const EdgeInsets.only(bottom: 12), child: GlassCard(onTap: () {}, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(x.$3, color: AppColors.primary, size: 30), const SizedBox(height: 18), Text(x.$1, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), const SizedBox(height: 6), Text(x.$2, style: const TextStyle(color: AppColors.muted))]))),
      const SizedBox(height: 12),
      GlassCard(color: AppColors.primary.withValues(alpha:.07), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Live Chat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), const SizedBox(height: 8), const Text('Kết nối với nhân viên hỗ trợ.', style: TextStyle(color: AppColors.muted)), const SizedBox(height: 14), FilledButton(onPressed: () {}, child: const Text('Bắt đầu trò chuyện'))])),
    ]),
  );
}
