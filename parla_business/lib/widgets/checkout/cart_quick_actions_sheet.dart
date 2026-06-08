import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class CartQuickActionsSheet extends StatelessWidget {
  const CartQuickActionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <({IconData icon, String label, bool danger})>[
      (icon: LucideIcons.heart, label: 'Bahşyş goş', danger: false),
      (icon: LucideIcons.percent, label: 'Sebet arzanladyşy', danger: false),
      (icon: LucideIcons.receipt, label: 'Satyş belligi', danger: false),
      (icon: LucideIcons.wallet, label: 'Hyzmat tölegi', danger: false),
      (icon: LucideIcons.save, label: 'Göwünlik hökmünde sakla', danger: false),
      (icon: LucideIcons.xCircle, label: 'Satyşy ýatyr', danger: true),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Text('Sebet hereketleri', style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          ...items.map((e) => ListTile(
                leading: Icon(e.icon, color: e.danger ? AppColors.danger : AppColors.textPrimary, size: 22),
                title: Text(e.label, style: AppTextStyles.titleMedium.copyWith(color: e.danger ? AppColors.danger : null)),
                onTap: () => context.pop(),
              )),
        ],
      ),
    );
  }
}

void showCartQuickActionsSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) => const CartQuickActionsSheet(),
  );
}
