import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mobile Homework',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routes: AppRoutes.getRoutes(),
      initialRoute: AppRoutes.initial,
    );
  }
}

