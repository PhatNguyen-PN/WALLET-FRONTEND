import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants.dart';
import '../../services/auth_state.dart';

class TransferScreen extends ConsumerStatefulWidget {
  const TransferScreen({super.key});

  @override
  ConsumerState<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends ConsumerState<TransferScreen> {
  final recipientController = TextEditingController();
  final recipientNameController = TextEditingController();
  final amountController = TextEditingController();
  final noteController = TextEditingController();
  bool loading = false;

  @override
  void dispose() {
    recipientController.dispose();
    recipientNameController.dispose();
    amountController.dispose();
    noteController.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    final recipient = recipientController.text.trim();
    final amountText = amountController.text.trim();
    final amount = num.tryParse(amountText);

    if (recipient.isEmpty) {
      _showError('Vui lòng nhập người nhận (email hoặc số điện thoại).');
      return;
    }
    if (amount == null || amount <= 0) {
      _showError('Số tiền không hợp lệ.');
      return;
    }

    setState(() => loading = true);

    try {
      final result = await ref.read(apiProvider).createTransfer(
        recipient,
        amount,
        recipientName: recipientNameController.text.trim(),
        note: noteController.text.trim(),
      );

      if (!mounted) return;

      final newBalance = result['newBalance'];
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Chuyển tiền thành công. Số dư mới: $newBalance VND'),
          backgroundColor: AppColors.success,
        ),
      );
    } on DioException catch (e) {
      final message = e.response?.data is Map
          ? (e.response?.data['message'] ?? 'Chuyển tiền thất bại.')
          : 'Chuyển tiền thất bại.';
      _showError(message.toString());
    } catch (_) {
      _showError('Có lỗi xảy ra, vui lòng thử lại.');
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: AppColors.danger),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Chuyển tiền')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Chuyển tiền nhanh',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              const SizedBox(height: 22),
              TextField(
                controller: recipientController,
                decoration: const InputDecoration(
                  labelText: 'Người nhận (email hoặc SĐT)',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: recipientNameController,
                decoration: const InputDecoration(
                  labelText: 'Tên người nhận (không bắt buộc)',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Số tiền (VND)',
                  prefixIcon: Icon(Icons.attach_money),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: noteController,
                decoration: const InputDecoration(
                  labelText: 'Lời nhắn (không bắt buộc)',
                  prefixIcon: Icon(Icons.edit_note),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: loading ? null : submit,
                child: loading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : const Text('Xác nhận chuyển tiền'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}