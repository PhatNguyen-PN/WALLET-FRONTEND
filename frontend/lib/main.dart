import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme.dart';
import 'services/auth_state.dart';
import 'screens/auth/login_screen.dart';
import 'screens/home/shell_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: VaultPayApp()));
}

class VaultPayApp extends ConsumerWidget {
  const VaultPayApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
        title: 'VaultPay',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        home: ref.watch(authProvider).user == null
            ? const LoginScreen()
            : const ShellScreen(),
      );
}
