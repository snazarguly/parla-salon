import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_spacing.dart';
import '../../widgets/common/parla_card.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  static const _items = [
    (AppStrings.dailySalesReport, '/reports/daily-sales', LucideIcons.trendingUp),
    (AppStrings.appointments, '/calendar', LucideIcons.calendar),
    (AppStrings.salesReport, '/checkout', LucideIcons.shoppingBag),
    (AppStrings.paymentsReport, '/checkout', LucideIcons.creditCard),
    (AppStrings.giftCardsReport, '/settings', LucideIcons.gift),
    (AppStrings.membershipsReport, '/settings', LucideIcons.users),
    (AppStrings.productOrders, '/settings', LucideIcons.package),
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.background,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: ParlaCard(
          padding: 0,
          child: Column(
            children: _items.map((item) {
              return ListTile(
                leading: Icon(item.$3, color: AppColors.primary),
                title: Text(item.$1, style: AppTextStyles.titleMedium),
                trailing: const Icon(LucideIcons.chevronRight, size: 18, color: AppColors.textTertiary),
                onTap: () => context.push(item.$2),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

