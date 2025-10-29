import 'package:flutter/material.dart';
import '../../features/auth/view/splash_page.dart';
import '../../features/auth/view/login_page.dart';
import '../../features/auth/view/signup_page.dart';
import '../../features/auth/view/home_page.dart';

class AppRoutes {
  static const String initial = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      initial: (context) => const SplashPage(),
      login: (context) => const LoginPage(),
      register: (context) => const SignupPage(),
      home: (context) => const HomePage(),
    };
  }
}

