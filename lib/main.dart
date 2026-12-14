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
        scaffoldBackgroundColor:
            const Color(0xFFD0D0A0),
        textTheme: ThemeData.light()
            .textTheme
            .apply(
              bodyColor:
                  const Color(0xFF400000),
              displayColor:
                  const Color(0xFF400000),
            ),
        colorScheme: ColorScheme.fromSeed(
          seedColor:
              const Color(0xFF400000),
          surface:
              const Color(0xFFD0D0A0),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor:
              Color(0xFFD0D0A0),
          foregroundColor:
              Color(0xFF400000),
          elevation: 0,
        ),
        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor:
              Color(0xFFF0F0B0),
          foregroundColor:
              Color(0xFF400000),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}