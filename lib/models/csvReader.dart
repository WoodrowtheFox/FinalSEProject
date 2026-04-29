import 'dart:io';
import 'package:csv/csv.dart';

class CSVReader {

  static const List<String> _allowedPaths = [ /// List of allowed file paths
    r"C:\flutter projects\FinalSEProject\Datasets\Fixed Future of Jobs AI Dataset.csv",
    r"C:\flutter projects\FinalSEProject\Datasets\Fixed Software Engineer Salaries.csv",
  ];

  static Future<List<List<dynamic>>> readCSV(String filePath) async { 
    if (!_allowedPaths.contains(filePath)) { // Check if the file path is allowed
      throw Exception('Invalid file path');
    }

    final file = File(filePath);
    if (!await file.exists()) { // Check if the file exists
      throw Exception('File not found: $filePath');
    }

    final content = await file.readAsString(); // Read the file content as a string
    return const CsvToListConverter().convert(content); // Convert the CSV content to a list of lists
  }

  /// Returns only the header row (first row) as a List<String>.
  static Future<List<String>> readHeaders(String filePath) async {
    final rows = await readCSV(filePath);
    if (rows.isEmpty) throw Exception('CSV file is empty');

    // The first row contains the column headers
    return rows.first.map((header) => header.toString()).toList();
  }

  /// Returns the data rows WITHOUT the header row.
  static Future<List<List<dynamic>>> readDataRows(String filePath) async {
    final rows = await readCSV(filePath);
    if (rows.length < 2) return [];

    return rows.sublist(1); // Skip index 0 (the header row)
  }
}