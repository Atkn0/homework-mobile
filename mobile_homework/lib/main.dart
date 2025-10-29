import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'features/auth/data/local_auth_repository.dart';
import 'features/auth/viewmodel/auth_viewmodel.dart';
import 'features/instructors/viewmodel/instructors_viewmodel.dart';
import 'features/infrastructure/viewmodel/infrastructure_viewmodel.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(LocalAuthRepository()),
        ),
        ChangeNotifierProvider(
          create: (_) => InstructorsViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => InfrastructureViewModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
