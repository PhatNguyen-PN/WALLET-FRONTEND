import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  void _showFaq(BuildContext context, String title, List<String> items) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: items
                .map((q) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.help_outline, size: 18, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Text(q)),
                ],
              ),
            ))
                .toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const VaultTopBar(title: 'Trung tâm hỗ trợ', back: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),
          const Text(
            'Bạn cần trợ giúp?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tìm câu trả lời về bảo mật, giao dịch và thẻ.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 24),
          const TextField(
            decoration: InputDecoration(
              hintText: 'Tìm kiếm câu trả lời…',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              onTap: () => _showFaq(context, 'Security', [
                'Làm sao để khôi phục tài khoản khi mất quyền truy cập?',
                'Cách bật/tắt xác thực sinh trắc học?',
                'App phát hiện giao dịch gian lận như thế nào?',
              ]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.shield_outlined, color: AppColors.primary, size: 30),
                  const SizedBox(height: 18),
                  const Text('Security', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  const Text(
                    'Khôi phục tài khoản, sinh trắc học và chống gian lận.',
                    style: TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              onTap: () => _showFaq(context, 'Transactions', [
                'Hạn mức chuyển tiền mỗi ngày là bao nhiêu?',
                'Giao dịch mất bao lâu để xử lý?',
                'Làm sao để tranh chấp một giao dịch?',
              ]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.payments_outlined, color: AppColors.primary, size: 30),
                  const SizedBox(height: 18),
                  const Text('Transactions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  const Text(
                    'Hạn mức, thời gian xử lý và tranh chấp giao dịch.',
                    style: TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              onTap: () => _showFaq(context, 'Cards', [
                'Cách tạo thẻ ảo mới?',
                'Làm sao để khóa thẻ vật lý khi bị mất?',
                'Thẻ ảo và thẻ vật lý khác nhau thế nào?',
              ]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.credit_card_outlined, color: AppColors.primary, size: 30),
                  const SizedBox(height: 18),
                  const Text('Cards', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  const Text(
                    'Thẻ ảo, thẻ vật lý và khóa thẻ.',
                    style: TextStyle(color: AppColors.muted),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            color: AppColors.primary.withValues(alpha: .07),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Live Chat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Kết nối với nhân viên hỗ trợ.', style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đang kết nối với nhân viên hỗ trợ...'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  child: const Text('Bắt đầu trò chuyện'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}