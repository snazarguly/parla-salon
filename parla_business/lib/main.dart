import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';
import 'providers/calendar_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Hide system status and navigation bars for a fullscreen calendar look
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // Match system overlays to app theme (icons light on colored background)
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const ParlaBusinessApp());
}

class ParlaBusinessApp extends StatelessWidget {
  const ParlaBusinessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => CalendarProvider())],
      child: MaterialApp.router(
        title: 'Parla Business',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: appRouter,
      ),
    );
  }
}
