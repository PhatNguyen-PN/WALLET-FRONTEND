import 'package:flutter/material.dart';
import '../../widgets/bottom_nav.dart';
import 'wallet_screen.dart';
import '../cards/cards_screen.dart';
import '../other/rewards_screen.dart';
import '../other/stats_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});
  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int index = 0;
  final pages = const [
    WalletScreen(),
    CardsScreen(),
    RewardsScreen(),
    StatsScreen()
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: index, children: pages),
        bottomNavigationBar: VaultBottomNav(
            index: index, onChanged: (i) => setState(() => index = i)),
        floatingActionButton: index == 1
            ? FloatingActionButton.extended(
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const CardsScreen(autoScan: true))),
                icon: const Icon(Icons.contactless),
                label: const Text('Quét NFC'))
            : null,
      );
}
