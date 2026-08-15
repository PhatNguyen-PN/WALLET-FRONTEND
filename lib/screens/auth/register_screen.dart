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
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  bool biometric = true;

  String? validateForm() {

    final email = emailController.text.trim();
    final phone = phoneController.text.trim();
    final password = passwordController.text;

    // 1. Kiểm tra Email (< 32 ký tự và đúng định dạng)
    if (email.isEmpty || email.length >= 32 || !email.contains('@')) {
      return 'Email không được để trống, phải dưới 32 ký tự và hợp lệ.';
    }

    // 2. Kiểm tra Số điện thoại (< 11 số, chỉ chứa số)
    if (phone.isEmpty || phone.length >= 11 || int.tryParse(phone) == null) {
      return 'Số điện thoại phải là dạng số và có độ dài dưới 11 chữ số.';
    }

    // 3. Kiểm tra Mật khẩu: Dưới 32 ký tự, có ít nhất 1 chữ hoa, có số và ít nhất 1 ký tự đặc biệt
    if (password.length >= 32 || password.isEmpty) {
      return 'Mật khẩu phải dưới 32 ký tự.';
    }
    bool hasUppercase = password.contains(RegExp(r'[A-Z]'));
    bool hasDigits = password.contains(RegExp(r'[0-9]'));
    bool hasSpecialCharacters = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    if (!hasUppercase || !hasDigits || !hasSpecialCharacters) {
      return 'Mật khẩu phải chứa ít nhất 1 chữ hoa, 1 chữ số và 1 ký tự đặc biệt.';
    }

    return null; // Hợp lệ hoàn toàn
  }

  Future<void> submit() async {
    // Kiểm tra lỗi trước khi gửi
    final String? errorMsg = validateForm();
    if (errorMsg != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMsg), backgroundColor: Colors.red),
      );
      return;
    }

    // Tiến hành gọi API đăng ký (Ép họ tên thành chữ viết hoa hoàn toàn nếu muốn)
    final formattedName = nameController.text.trim().toUpperCase();

    final ok = await ref.read(authProvider.notifier).register(
      formattedName,
      emailController.text.trim(),
      passwordController.text,
      phoneController.text.trim(),
      biometric,
    );

    if (!mounted) return;

    if (ok) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const ShellScreen()),
            (r) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thất bại. Email có thể đã tồn tại.'),
          backgroundColor: Colors.red,
        ),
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
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800)),
              const SizedBox(height: 24),
              TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                      labelText: 'Họ và tên (Viết hoa)',
                      prefixIcon: Icon(Icons.person_outline))),
              const SizedBox(height: 14),
              TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                      labelText: 'Email (Dưới 32 ký tự)',
                      prefixIcon: Icon(Icons.email_outlined))),
              const SizedBox(height: 14),
              TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                      labelText: 'Số điện thoại (Dưới 11 số)',
                      prefixIcon: Icon(Icons.phone_outlined))),
              const SizedBox(height: 14),
              TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                      labelText: 'Mật khẩu (Hoa, Số, Ký tự đặc biệt, <32)',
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