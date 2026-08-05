import 'package:flutter/material.dart';

import 'package:nutrimind_ai/features/main_nav.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../language/locale_aware_route.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String scanner = '/scanner';
  static const String chat = '/chat';
  static const String history = '/history';
  static const String profile = '/profile';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: localeAware((context) => const LoginView()),
    register: localeAware((context) => const RegisterView()),
    home: localeAware((context) => const MainNavView()),
  };
}
