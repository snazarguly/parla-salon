import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/currency_utils.dart';
import '../../widgets/common/parla_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final modules = [
      (AppStrings.homeModule, LucideIcons.layoutDashboard, '/dashboard'),
      (AppStrings.clients, LucideIcons.users, '/clients'),
      (AppStrings.onlineBooking, LucideIcons.globe, '/calendar'),
      (AppStrings.catalog, LucideIcons.bookOpen, '/settings'),
      (AppStrings.marketing, LucideIcons.megaphone, '/settings'),
      (AppStrings.team, LucideIcons.users, '/settings'),
      (AppStrings.reports, LucideIcons.barChart2, '/reports'),
      (AppStrings.addons, LucideIcons.puzzle, '/settings'),
    ];

    return ColoredBox(
      color: AppColors.background,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppColors.kShadowMd,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.businessWallet, style: AppTextStyles.titleMedium.copyWith(color: Colors.white70)),
                Text(CurrencyUtils.formatManat(0), style: AppTextStyles.displaySmall.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                ParlaButton(
                  text: AppStrings.viewWallet,
                  type: ParlaButtonType.outlined,
                  height: 40,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
            ),
            itemCount: modules.length,
            itemBuilder: (context, i) {
              final m = modules[i];
              return Material(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => context.go(m.$3),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(m.$2, color: AppColors.primary, size: 28),
                      const SizedBox(height: 8),
                      Text(m.$1, style: AppTextStyles.labelMedium, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          _tile(Icons.settings, 'Sazlamalar'),
          _tile(Icons.insights, AppStrings.performance),
          _tile(Icons.person_add, AppStrings.inviteFriend),
          _tile(Icons.language, AppStrings.language, trailing: AppStrings.languageValue),
          _tile(Icons.notifications, AppStrings.updates, showDot: true),
          _tile(Icons.help_outline, AppStrings.help),
          _tile(Icons.menu_book, AppStrings.guides),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String title, {String? trailing, bool showDot = false}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary),
      title: Text(title, style: AppTextStyles.titleMedium),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailing != null) Text(trailing, style: AppTextStyles.bodySmall),
          if (showDot)
            Container(
              width: 8,
              height: 8,
              margin: const EdgeInsets.only(left: 8),
              decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
            ),
          const Icon(Icons.chevron_right, color: AppColors.textTertiary),
        ],
      ),
    );
  }
}
