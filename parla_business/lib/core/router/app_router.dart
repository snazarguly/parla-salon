import 'package:go_router/go_router.dart';
import '../../screens/calendar/calendar_screen.dart';
import '../../screens/messages/messages_screen.dart';
import '../../screens/notifications/notifications_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/sales/sales_screen.dart';
import '../../screens/customers/customers_screen.dart';
import '../../screens/menu/menu_screen.dart';
import '../../screens/add/add_entry_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/calendar',
  routes: [
    GoRoute(
      path: '/calendar',
      builder: (context, state) => const CalendarScreen(),
    ),
    GoRoute(
      path: '/messages',
      builder: (context, state) => const MessagesScreen(),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(path: '/sales', builder: (context, state) => const SalesScreen()),
    GoRoute(
      path: '/customers',
      builder: (context, state) => const CustomersScreen(),
    ),
    GoRoute(path: '/menu', builder: (context, state) => const MenuScreen()),
    GoRoute(
      path: '/add/:type',
      builder: (context, state) {
        final type = state.params['type'] ?? 'item';
        return AddEntryScreen(type: type);
      },
    ),
  ],
);
