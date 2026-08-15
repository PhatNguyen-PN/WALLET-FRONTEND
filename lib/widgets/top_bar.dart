import 'package:flutter/material.dart';
import '../core/constants.dart';

class VaultTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool back;
  final VoidCallback? onAction;
  final VoidCallback? onProfileTap;

  const VaultTopBar({
    super.key,
    required this.title,
    this.back = false,
    this.onAction,
    this.onProfileTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) => AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    leading: back
        ? IconButton(
      icon: const Icon(Icons.arrow_back_ios_new),
      onPressed: () => Navigator.maybePop(context),
    )
        : Padding(
      padding: const EdgeInsets.all(12),
      child: GestureDetector(
        onTap: onProfileTap,
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
          ),
          child: const Icon(Icons.person_outline, size: 20),
        ),
      ),
    ),
    title: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
    actions: [
      IconButton(
        onPressed: onAction,
        icon: const Icon(Icons.security_outlined),
        color: AppColors.text,
      ),
    ],
  );
}