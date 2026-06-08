import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class TopHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>? customActions;

  const TopHeader({
    super.key,
    required this.title,
    this.showBackButton = false,
    this.customActions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      leading: showBackButton
          ? IconButton(
              icon: const Icon(LucideIcons.arrowLeft, color: AppColors.textPrimary),
              onPressed: () => context.pop(),
            )
          : IconButton(
              icon: const Icon(LucideIcons.menu, color: AppColors.textPrimary),
              onPressed: () {
                final scaffold = Scaffold.maybeOf(context);
                if (scaffold?.hasDrawer ?? false) {
                  scaffold!.openDrawer();
                }
              },
            ),
      title: Text(
        title,
        style: AppTextStyles.headlineSmall.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
      centerTitle: true,
      actions: customActions ??
          [
            IconButton(
              icon: const Icon(LucideIcons.messageSquare, color: AppColors.textPrimary),
              onPressed: () {
                // Navigate to messages / chats
              },
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.bell, color: AppColors.textPrimary),
                  onPressed: () {
                    context.push('/notifications');
                  },
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.danger,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 8,
                      minHeight: 8,
                    ),
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () => context.push('/settings'),
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0, left: 8.0),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withOpacity(0.2),
                    border: Border.all(color: AppColors.primary, width: 1.5),
                  ),
                  child: const Center(
                    child: Text(
                      'S', // Initial of Süleýman
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60.0);
}
