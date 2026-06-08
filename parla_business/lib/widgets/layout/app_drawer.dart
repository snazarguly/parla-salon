import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                AppStrings.appName,
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const Divider(),
            _tile(context, LucideIcons.layoutDashboard, 'Baş sahypa', '/dashboard'),
            _tile(context, LucideIcons.calendar, AppStrings.navCalendar, '/calendar'),
            _tile(context, LucideIcons.users, AppStrings.navClients, '/clients'),
            _tile(context, LucideIcons.shoppingCart, 'Sepet', '/checkout'),
            _tile(context, LucideIcons.barChart2, AppStrings.navReports, '/reports'),
            _tile(context, LucideIcons.bell, AppStrings.notifications, '/notifications'),
            _tile(context, LucideIcons.settings, AppStrings.navSettings, '/settings'),
          ],
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, IconData icon, String label, String path) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 22),
      title: Text(label, style: AppTextStyles.titleMedium),
      onTap: () {
        Navigator.pop(context);
        context.go(path);
      },
    );
  }
}
