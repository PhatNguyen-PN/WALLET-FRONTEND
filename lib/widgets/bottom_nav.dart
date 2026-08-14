import 'package:flutter/material.dart';
import '../core/constants.dart';

class VaultBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;
  const VaultBottomNav({super.key, required this.index, required this.onChanged});

  @override
  Widget build(BuildContext context) => NavigationBar(
    selectedIndex: index,
    onDestinationSelected: onChanged,
    backgroundColor: AppColors.surface.withValues(alpha: .96),
    indicatorColor: AppColors.primary.withValues(alpha: .14),
    destinations: const [
      NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), selectedIcon: Icon(Icons.account_balance_wallet), label: 'Wallet'),
      NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments), label: 'Payments'),
      NavigationDestination(icon: Icon(Icons.confirmation_num_outlined), selectedIcon: Icon(Icons.confirmation_num), label: 'Passes'),
      NavigationDestination(icon: Icon(Icons.shield_outlined), selectedIcon: Icon(Icons.shield), label: 'Security'),
    ],
  );
}
