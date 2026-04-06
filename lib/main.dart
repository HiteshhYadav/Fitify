import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../../app/theme.dart';

void main() {
  runApp(const FitifyApp());
}

class FitifyApp extends StatelessWidget {
  const FitifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitify',
      debugShowCheckedModeBanner: false,
      theme: FitifyTheme.lightTheme,
      initialRoute: AppRoutes.onboarding,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
