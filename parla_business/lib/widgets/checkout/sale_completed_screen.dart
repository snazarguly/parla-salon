import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SaleCompletedScreen extends StatefulWidget {
  final String? saleId;

  const SaleCompletedScreen({super.key, this.saleId});

  @override
  State<SaleCompletedScreen> createState() => _SaleCompletedScreenState();
}

class _SaleCompletedScreenState extends State<SaleCompletedScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _controller.forward();
    Future<void>.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      final id = widget.saleId;
      if (id != null) {
        context.go('/sales/$id');
      } else {
        context.go('/dashboard');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            ScaleTransition(
              scale: _scale,
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Icon(LucideIcons.check, color: Colors.white, size: 48),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              AppStrings.saleCompleted,
              style: AppTextStyles.displaySmall.copyWith(fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            TextButton(onPressed: () {}, child: const Text(AppStrings.needHelp)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
