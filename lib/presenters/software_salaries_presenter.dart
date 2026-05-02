import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';
import '../views/softwareSalaries_viewContract.dart';
import '../models/csvReader.dart';
import '../views/software_salaries_detail_view.dart';

class SoftwareSalariesPresenter implements JobsPresenter {
  final JobsView view;

  static const path = CSVReader.softwareSalaries;

  List<JobRow> favorites = [];

  SoftwareSalariesPresenter(this.view);

  @override
  Future<void> loadData() async {
    view.showLoading();

    try {
      final allRows = await CSVReader.readCSV(path);
      final keys = allRows.first.map((e) => e.toString()).toList();

      final rows = allRows.sublist(1).map((row) {
        return JobRow(Map.fromIterables(keys, row));
      }).toList();

      view.showRows(rows);
    } catch (e) {
      view.showError(e.toString());
    } finally {
      view.hideLoading();
    }
  }

  @override
  void onRowTapped(JobRow row, BuildContext context) {
    // Navigate to the detail view, passing the row
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => JobDetailView(row: row)),
    );
  }

  void onRowLongPressed(JobRow row, BuildContext context) {
    // Handle long press on a row
  }

  void onIconTapped(JobRow row, BuildContext context) {
    favorites.add(row);
  }
}