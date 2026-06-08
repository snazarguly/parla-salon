import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'repeat_options_sheet.dart';

class QuickActionsSheet extends StatelessWidget {
  final VoidCallback? onNoShow;
  final VoidCallback? onCancel;

  const QuickActionsSheet({super.key, this.onNoShow, this.onCancel});

  Widget _item(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    final fg = color ?? AppColors.textPrimary;
    return ListTile(
      leading: Icon(icon, color: fg, size: 22),
      title: Text(label, style: AppTextStyles.titleMedium.copyWith(color: fg)),
      trailing: const Icon(LucideIcons.chevronRight, size: 18, color: AppColors.textTertiary),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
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
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Text('Çalt hereketler', style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.w700)),
          _item(context, icon: LucideIcons.clipboardList, label: 'Bellik goş', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.fileText, label: 'Form goş', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.activity, label: 'Ýazgy işjeňligini gör', onTap: () => context.pop()),
          _item(
            context,
            icon: LucideIcons.repeat,
            label: 'Gaýtalama düz',
            onTap: () {
              context.pop();
              showRepeatOptionsSheet(context: context);
            },
          ),
          _item(context, icon: LucideIcons.users, label: 'Topara goş', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.refreshCw, label: 'Täzeden ýaz', onTap: () => context.pop()),
          _item(context, icon: LucideIcons.clock, label: 'Wagtyny üýtget', onTap: () => context.pop()),
          _item(
            context,
            icon: LucideIcons.userX,
            label: 'No-show',
            color: AppColors.danger,
            onTap: () {
              context.pop();
              onNoShow?.call();
            },
          ),
          _item(
            context,
            icon: LucideIcons.xCircle,
            label: 'Ýatyr',
            color: AppColors.danger,
            onTap: () {
              context.pop();
              onCancel?.call();
            },
          ),
        ],
      ),
    );
  }
}

void showQuickActionsSheet({
  required BuildContext context,
  VoidCallback? onNoShow,
  VoidCallback? onCancel,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => QuickActionsSheet(onNoShow: onNoShow, onCancel: onCancel),
  );
}
