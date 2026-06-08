import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AddModal extends StatelessWidget {
  const AddModal({super.key});

  Widget _buildModalItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primarySoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        label,
        style: AppTextStyles.titleMedium.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: const Icon(LucideIcons.chevronRight, color: AppColors.textTertiary, size: 18),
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
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Çalt goşmak',
                  style: AppTextStyles.headlineSmall.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  icon: const Icon(LucideIcons.x, color: AppColors.textSecondary, size: 20),
                  onPressed: () => context.pop(),
                ),
              ],
            ),
          ),
          const Divider(),
          _buildModalItem(
            icon: LucideIcons.calendarPlus,
            label: 'Täze ýazgy (Appointment)',
            onTap: () {
              context.pop();
              context.push('/appointments/new');
            },
          ),
          _buildModalItem(
            icon: LucideIcons.users,
            label: 'Toparlaýyn ýazgy',
            onTap: () {
              context.pop();
              // Future flow
            },
          ),
          _buildModalItem(
            icon: LucideIcons.clock,
            label: 'Böklenen wagt (Blocked time)',
            onTap: () {
              context.pop();
              // Future flow
            },
          ),
          _buildModalItem(
            icon: LucideIcons.shoppingBag,
            label: 'Täze satyş (Sale)',
            onTap: () {
              context.pop();
              context.push('/checkout');
            },
          ),
          _buildModalItem(
            icon: LucideIcons.creditCard,
            label: 'Çalt töleg (Quick payment)',
            onTap: () {
              context.pop();
              context.push('/checkout');
            },
          ),
        ],
      ),
    );
  }
}

void showAddModal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => const AddModal(),
  );
}
