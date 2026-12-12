import 'package:flutter/material.dart';

import '../models/dataset.dart';
import '../services/storage_service.dart';
import 'dataset_screen.dart';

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

  Future<void> loadDatasets() async {
    final loadedDatasets =
        await storageService.loadDatasets();

    setState(() {
      datasets.clear();
      datasets.addAll(loadedDatasets);
    });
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

                  storageService
                      .saveDatasets(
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            DatasetScreen(
                          dataset:
                              datasets[index],
                        ),
                      ),
                    );
                  },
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
}