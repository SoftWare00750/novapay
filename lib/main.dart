import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'core/responsive.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nova Pay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      // Keeps the phone-shaped layout centered and legible on tablets and
      // desktop windows, while leaving phone layouts completely untouched.
      builder: (context, child) =>
          MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.2,
            child: ResponsiveViewport(child: child ?? const SizedBox.shrink()),
          ),
      home: const SplashScreen(),
    );
  }
}
