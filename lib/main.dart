import 'dart:async';

import 'package:flutter/material.dart';
import 'models/dataset.dart';
import 'services/storage_service.dart';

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

class DatasetListScreen extends StatefulWidget {
  const DatasetListScreen({super.key});

  @override
  State<DatasetListScreen> createState() =>
      _DatasetListScreenState();
}

class _DatasetListScreenState
    extends State<DatasetListScreen> {

  final StorageService storageService =
    StorageService();
  final List<Dataset> datasets = [];

  @override
  void initState() {
    super.initState();
    loadDatasets();
  }

  void createDataset() {
    final controller =
        TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Create Dataset',
          ),
          content: TextField(
            controller: controller,
            decoration:
                const InputDecoration(
              hintText: 'Dataset Name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
              ),
            ),
            ElevatedButton(
              onPressed: () {
                final name =
                    controller.text.trim();

                if (name.isNotEmpty) {
                  setState(() {
                    datasets.add(
                      Dataset(
                        name: name,
                      ),
                    );
                  });

                  storageService.saveDatasets(
                    datasets,
                  );
                }

                Navigator.pop(context);
              },
              child: const Text(
                'Create',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GRM'),
      ),
      body: datasets.isEmpty
          ? const Center(
              child: Text(
                'No datasets yet',
                style: TextStyle(
                  fontSize: 20,
                ),
              ),
            )
          : ListView.builder(
              itemCount: datasets.length,
              itemBuilder:
                  (context, index) {
                return ListTile(
                  title: Text(
                    datasets[index].name,
                  ),
                );
              },
            ),
      floatingActionButton:
          FloatingActionButton(
        onPressed: createDataset,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> loadDatasets() async {
    final loadedDatasets =
        await storageService.loadDatasets();

    setState(() {
      datasets.clear();
      datasets.addAll(loadedDatasets);
    });
  }
}