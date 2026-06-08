class NotificationItem {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final String clientInitial;
  final bool isUnread;
  final String category;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.clientInitial,
    this.isUnread = false,
    this.category = 'appointments',
  });
}
