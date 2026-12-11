import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/dataset.dart';

class StorageService {
  static const String key = 'datasets';

  Future<List<Dataset>> loadDatasets() async {
    final prefs =
        await SharedPreferences.getInstance();

    final data = prefs.getStringList(key) ?? [];

    return data
        .map(
          (e) => Dataset.fromJson(
            jsonDecode(e),
          ),
        )
        .toList();
  }

  Future<void> saveDatasets(
    List<Dataset> datasets,
  ) async {
    final prefs =
        await SharedPreferences.getInstance();

    final data = datasets
        .map(
          (e) => jsonEncode(
            e.toJson(),
          ),
        )
        .toList();

    await prefs.setStringList(
      key,
      data,
    );
  }
}