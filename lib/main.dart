import 'dart:async';

import 'package:flutter/material.dart';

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

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Timer(
      const Duration(seconds: 1),
      () {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (_) =>
                const DatasetListScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset(
          'assets/images/logo-grm-1024.png',
          width: 250,
        ),
      ),
    );
  }
}

class DatasetListScreen extends StatelessWidget {
  const DatasetListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GRM'),
      ),
      body: const Center(
        child: Text(
          'No datasets yet',
          style: TextStyle(fontSize: 20),
        ),
      ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}