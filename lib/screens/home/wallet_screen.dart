import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants.dart';
import '../../services/auth_state.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/top_bar.dart';
import '../nfc/nfc_scan_screen.dart';
import '../other/qr_screen.dart';
import '../other/support_screen.dart';
import '../other/transfer_screen.dart';
import '../auth/login_screen.dart';
class WalletScreen extends ConsumerWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return Scaffold(
      appBar: VaultTopBar(
        title: 'VaultPay',
        onProfileTap: () => _showProfileMenu(context, ref),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 30),
        children: [
          Text(
            'Xin chào, ${user?.fullName.split(' ').first ?? 'bạn'}',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            'Ví thanh toán và thẻ của bạn',
            style: TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 22),
          GlassCard(
            padding: const EdgeInsets.all(24),
            color: AppColors.primary.withValues(alpha: .09),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'THẺ THANH TOÁN',
                  style: TextStyle(
                    color: AppColors.muted,
                    letterSpacing: 1.4,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 190,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF142A4A), Color(0xFF5B4BC4)],
                    ),
                  ),
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Icon(Icons.contactless, color: Colors.white),
                          Text(
                            'VISA',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Text(
                        '••••  ••••  ••••  4812',
                        style: TextStyle(
                          fontSize: 22,
                          letterSpacing: 2,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'VALID THRU   ••/••',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white70,
                        ),
                      ),
                    ], // Fix: Thêm dấu ngoặc đóng danh sách widget cho thẻ VISA
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NfcScanScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.nfc),
                        label: const Text('Quét thẻ NFC'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const QrScreen(),
                          ),
                        ),
                        icon: const Icon(Icons.qr_code_scanner),
                        label: const Text('QR'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GlassCard(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const TransferScreen(),
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.bolt, color: AppColors.warning),
                      SizedBox(height: 12),
                      Text('Chuyển tiền'),
                      SizedBox(height: 4),
                      Text(
                        'Nhanh & an toàn',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GlassCard(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SupportScreen(),
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.support_agent, color: AppColors.primary),
                      SizedBox(height: 12),
                      Text('Hỗ trợ'),
                      SizedBox(height: 4),
                      Text(
                        'Trợ giúp 24/7',
                        style: TextStyle(color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Điểm thưởng & Hoàn tiền',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Text(
                  '${user?.points ?? 0} điểm',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: .68,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Còn 550.000 VND để nhận huy hiệu Platinum.',
                  style: TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}

void _showProfileMenu(BuildContext context, WidgetRef ref) {
  final user = ref.read(authProvider).user;
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user?.fullName ?? '',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            Text(
              user?.email ?? '',
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.danger),
              title: const Text('Đăng xuất', style: TextStyle(color: AppColors.danger)),
              onTap: () async {
                Navigator.of(sheetContext).pop();
                await ref.read(authProvider.notifier).logout();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (r) => false,
                  );
                }
              },
            ),
          ],
        ),
      ),
    ),
  );
}


