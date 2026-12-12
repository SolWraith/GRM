import 'package:flutter/material.dart';

import '../models/dataset.dart';

class DatasetScreen extends StatelessWidget {
  final Dataset dataset;

  const DatasetScreen({
    super.key,
    required this.dataset,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Scaffold(
        appBar: AppBar(
          title: Text(dataset.name),
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'Group Inventory',
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(
              child: Text(
                'Group Inventory',
              ),
            ),
          ],
        ),
      ),
    );
  }
}