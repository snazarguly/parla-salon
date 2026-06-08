import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class BottomNav extends StatelessWidget {
  final String currentPath;
  const BottomNav({super.key, required this.currentPath});

  bool _isActive(String path) {
    if (path == '/dashboard') {
      return currentPath == '/dashboard';
    }
    return currentPath.startsWith(path);
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String path,
  }) {
    final active = _isActive(path);
    final color = active ? AppColors.primary : AppColors.muted;

    return Expanded(
      child: InkWell(
        onTap: () {
          if (!active) {
            context.go(path);
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: color,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            context: context,
            icon: LucideIcons.calendar,
            label: 'Sene-nama',
            path: '/calendar',
          ),
          _buildNavItem(
            context: context,
            icon: LucideIcons.users,
            label: 'Müşderiler',
            path: '/clients',
          ),
          // Spacer for FloatingActionButton in center Docked
          const Expanded(child: SizedBox()),
          _buildNavItem(
            context: context,
            icon: LucideIcons.barChart2,
            label: 'Hasabatlar',
            path: '/reports',
          ),
          _buildNavItem(
            context: context,
            icon: LucideIcons.settings,
            label: 'Sazlamalar',
            path: '/settings',
          ),
        ],
      ),
    );
  }
}
