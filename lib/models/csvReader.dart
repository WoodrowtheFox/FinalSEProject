import 'dart:io';
import 'package:csv/csv.dart';
import 'package:flutter/services.dart';

class CSVReader {
  // Use simple asset names instead of full Windows paths
    static const String jobsDataset = 'assets/Fixed Future of Jobs AI Dataset.csv';
    static const String softwareSalaries = 'assets/Fixed Software Engineer Salaries.csv';

    static final List<String> _allowedPaths = [
      jobsDataset,
      softwareSalaries,
    ];

  static Future<List<List<dynamic>>> readCSV(String assetPath) async {
    if (!_allowedPaths.contains(assetPath)) {
      throw Exception('Invalid asset path: $assetPath');
    }

    // rootBundle reads from the assets folder, works on all platforms
    final content = await rootBundle.loadString(assetPath);
    return const CsvToListConverter().convert(content);
  }

  /// Returns only the header row (first row) as a List<String>.
  static Future<List<String>> readHeaders(String assetPath) async {
    final rows = await readCSV(assetPath);
    if (rows.isEmpty) throw Exception('CSV file is empty');

    // The first row contains the column headers
    return rows.first.map((header) => header.toString()).toList();
  }

  /// Returns the data rows WITHOUT the header row.
  static Future<List<List<dynamic>>> readDataRows(String assetPath) async {
    final rows = await readCSV(assetPath);
    if (rows.length < 2) return [];

    return rows.sublist(1); // Skip index 0 (the header row)
  }
}