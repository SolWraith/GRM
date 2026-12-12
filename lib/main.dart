import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';

void main() {
  runApp(const GrmApp());
}

class GrmApp extends StatelessWidget {
  const GrmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GRM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFE6D7A8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B6A3D),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}