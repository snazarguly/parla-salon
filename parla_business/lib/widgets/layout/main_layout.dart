import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/date_utils.dart';
import '../../screens/clients/clients_screen.dart';
import 'add_modal.dart';
import 'app_drawer.dart';
import 'bottom_nav.dart';
import 'top_header.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  const MainLayout({super.key, required this.child});

  /// Ekranlar öz başlygyny (AppBar / SliverAppBar) ulanýar — shell başlygyny gizle.
  bool _screenOwnsAppBar(String path) {
    if (path == '/calendar') return true;
    if (path.startsWith('/notifications')) return true;
    if (path.startsWith('/appointments')) return true;
    if (RegExp(r'^/clients/[^/]+$').hasMatch(path)) return true;
    if (path.startsWith('/sales/')) return true;
    if (path == '/checkout/complete') return true;
    return false;
  }

  bool _showBackButton(String path) {
    final segments = path.split('/').where((s) => s.isNotEmpty).length;
    return segments > 1 ||
        path.contains('/new') ||
        path.startsWith('/notifications');
  }

  String _getTitleForPath(String path) {
    if (path.startsWith('/reports/daily-sales')) return AppStrings.dailySalesReport;
    if (path.startsWith('/reports')) return AppStrings.navReports;
    if (path.startsWith('/clients')) {
      if (path.split('/').length > 2) return 'Müşderi maglumaty';
      return AppStrings.clients;
    }
    if (path.startsWith('/appointments')) {
      if (path.contains('/new')) return AppStrings.newAppointment;
      return 'Ýazgy maglumaty';
    }
    if (path.startsWith('/checkout')) return 'Sepet / Töleg';
    if (path.startsWith('/notifications')) return AppStrings.notifications;
    if (path.startsWith('/settings')) return AppStrings.navSettings;
    if (path.startsWith('/sales')) return 'Satyş maglumaty';
    if (path == '/dashboard') return AppStrings.greeting;
    return AppStrings.appName;
  }

  List<Widget>? _customActionsForPath(String path) {
    if (path == '/dashboard') {
      final today = DateTime(2026, 5, 23);
      return [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: Center(
            child: Text(
              ParlaDateUtils.formatTurkmenDate(today),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ];
    }
    return null;
  }

  PreferredSizeWidget? _buildAppBar(BuildContext context, String path) {
    if (_screenOwnsAppBar(path)) return null;

    final title = _getTitleForPath(path);
    final showBack = _showBackButton(path);

    if (path == '/clients') {
      return TopHeader(
        title: title,
        showBackButton: showBack,
        customActions: [
          IconButton(
            icon: const Icon(LucideIcons.moreVertical, color: AppColors.textPrimary),
            onPressed: () => showClientsMenu(context),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(AppStrings.addNew),
          ),
        ],
      );
    }

    return TopHeader(
      title: title,
      showBackButton: showBack,
      customActions: _customActionsForPath(path),
    );
  }

  bool _hideFab(String path) {
    return path.contains('/new') ||
        path.startsWith('/appointments/') ||
        path.startsWith('/sales/') ||
        path == '/checkout/complete' ||
        RegExp(r'^/clients/[^/]+$').hasMatch(path);
  }

  @override
  Widget build(BuildContext context) {
    final state = GoRouterState.of(context);
    final currentPath = state.uri.path;
    final appBar = _buildAppBar(context, currentPath);

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: appBar,
      body: SafeArea(
        top: appBar == null,
        child: child,
      ),
      floatingActionButton: (currentPath == '/calendar' || _hideFab(currentPath))
          ? null
          : FloatingActionButton.small(
              onPressed: () => showAddModal(context),
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.surface,
              shape: const CircleBorder(),
              elevation: 3,
              child: const Icon(LucideIcons.plus, size: 22),
            ),
      floatingActionButtonLocation: (currentPath == '/calendar' || _hideFab(currentPath))
          ? null
          : FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: currentPath == '/calendar'
          ? null
          : BottomAppBar(
              shape: const CircularNotchedRectangle(),
              notchMargin: 8.0,
              color: AppColors.surface,
              elevation: 16,
              padding: EdgeInsets.zero,
              child: BottomNav(currentPath: currentPath),
            ),
    );
  }
}
