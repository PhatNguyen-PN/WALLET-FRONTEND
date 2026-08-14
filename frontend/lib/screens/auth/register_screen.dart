import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/auth_state.dart';
import '../home/shell_screen.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  bool biometric = true;

  Future<void> submit() async {
    if ([name.text, email.text, password.text].any((x) => x.isEmpty)) {
      return;
    }
    final ok = await ref
        .read(authProvider.notifier)
        .register(name.text, email.text, password.text, phone.text, biometric);
    if (!mounted) {
      return;
    }
    if (ok) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const ShellScreen()),
        (r) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content:
                Text('Không thể tạo tài khoản. Kiểm tra email và mật khẩu.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Đăng ký tài khoản')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Tạo VaultPay',
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 24),
                  TextField(
                      controller: name,
                      decoration: const InputDecoration(
                          labelText: 'Họ và tên',
                          prefixIcon: Icon(Icons.person_outline))),
                  const SizedBox(height: 14),
                  TextField(
                      controller: email,
                      decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined))),
                  const SizedBox(height: 14),
                  TextField(
                      controller: phone,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                          labelText: 'Số điện thoại',
                          prefixIcon: Icon(Icons.phone_outlined))),
                  const SizedBox(height: 14),
                  TextField(
                      controller: password,
                      obscureText: true,
                      decoration: const InputDecoration(
                          labelText: 'Mật khẩu',
                          prefixIcon: Icon(Icons.lock_outline))),
                  const SizedBox(height: 14),
                  SwitchListTile(
                    value: biometric,
                    onChanged: (v) => setState(() => biometric = v),
                    title: const Text('Bật sinh trắc học'),
                    subtitle: const Text(
                        'Dùng xác thực thiết bị cho các thao tác nhạy cảm.'),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                      onPressed: submit, child: const Text('Tạo tài khoản')),
                ],
              ),
            ),
          ),
        ),
      );
}
