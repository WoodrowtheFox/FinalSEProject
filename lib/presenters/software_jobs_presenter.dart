import 'package:flutter/material.dart';
import '../models/softwareJob_row.dart';
import '../views/softwareJobs_viewContract.dart';
import '../models/csvReader.dart';
import '../views/software_jobs_detail_view.dart';

class JobsPresenterImpl implements JobsPresenter {
  final JobsView view;

  static const path =
      r"C:\flutter projects\FinalSEProject\Datasets\Fixed Future of Jobs AI Dataset.csv";

  JobsPresenterImpl(this.view);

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
}