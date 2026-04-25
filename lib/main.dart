import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/course_provider.dart';
import 'providers/admin_dashboard_provider.dart';
import 'providers/user_management_provider.dart';
import 'providers/course_management_provider.dart';
import 'providers/lesson_player_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProxyProvider<AuthProvider, CourseProvider>(
          create: (_) => CourseProvider(),
          update: (_, auth, course) => course!..updateAuth(auth),
        ),
        ChangeNotifierProvider(create: (_) => AdminDashboardProvider()),
        ChangeNotifierProvider(create: (_) => UserManagementProvider()),
        ChangeNotifierProvider(create: (_) => CourseManagementProvider()),
        ChangeNotifierProvider(create: (_) => LessonPlayerProvider()),
      ],
      child: const TdemyApp(),
    ),
  );
}

class TdemyApp extends StatefulWidget {
  const TdemyApp({super.key});

  @override
  State<TdemyApp> createState() => _TdemyAppState();
}

class _TdemyAppState extends State<TdemyApp> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  void _initializeApp() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthProvider>().checkAuth();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return MaterialApp.router(
      title: 'TDEMY',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router(authProvider),
      debugShowCheckedModeBanner: false,
    );
  }
}
