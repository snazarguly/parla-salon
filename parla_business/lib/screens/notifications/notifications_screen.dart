import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: const Center(child: Text('Notifications: Notes / Reviews / Tips / Online sales')),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/date_utils.dart';
import '../../core/utils/dummy_data.dart';
import '../../models/notification_item.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(LucideIcons.arrowLeft),
            onPressed: () => context.pop(),
          ),
          title: const Text(AppStrings.notifications),
          bottom: TabBar(
            tabs: [
              Tab(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(AppStrings.notifAppointments),
                    if (dummyNotifications.any((n) => n.isUnread)) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(color: AppColors.danger, shape: BoxShape.circle),
                        child: const Text('1', style: TextStyle(color: Colors.white, fontSize: 10)),
                      ),
                    ],
                  ],
                ),
              ),
              const Tab(text: AppStrings.notifReviews),
              const Tab(text: AppStrings.notifTips),
              const Tab(text: AppStrings.notifOnlineSales),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _list('appointments'),
            _list('reviews'),
            _list('tips'),
            _list('online'),
          ],
        ),
      ),
    );
  }

  Widget _list(String category) {
    final items = category == 'online'
        ? <NotificationItem>[]
        : dummyNotifications.where((n) => n.category == category).toList();
    if (items.isEmpty) {
      return const Center(child: Text('Duýduryş ýok'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (_, i) => _NotificationCard(item: items[i]),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationItem item;
  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: Stack(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primarySoft,
              child: Text(item.clientInitial, style: TextStyle(color: AppColors.primary)),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(color: AppColors.surface, shape: BoxShape.circle),
                child: const Icon(LucideIcons.calendar, size: 12, color: AppColors.primary),
              ),
            ),
          ],
        ),
        title: Text(item.title, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item.body, style: AppTextStyles.bodySmall),
            Text(ParlaDateUtils.formatTime(item.time), style: AppTextStyles.labelSmall),
          ],
        ),
        trailing: item.isUnread
            ? Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.info, shape: BoxShape.circle))
            : null,
      ),
    );
  }
}
