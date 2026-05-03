import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';
import '../views/softwareSalaries_viewContract.dart';
import '../models/csvReader.dart';
import '../views/software_salaries_detail_view.dart';

class AiCareerPresenter implements JobsPresenter {
  final JobsView view;
  List<JobRow> _allRows = []; 

  List<JobRow> get allRows => _allRows;

  AiCareerPresenter(this.view);

  @override
  Future<void> loadData() async {
    view.showLoading();
    try {
      final allRows = await CSVReader.readCSV(CSVReader.jobsDataset);
      final keys = allRows.first.map((e) => e.toString()).toList();

      _allRows = allRows.sublist(1).map((row) {
        return JobRow(Map.fromIterables(keys, row));
      }).toList();

      view.showRows(_allRows);
    } catch (e) {
      view.showError(e.toString());
    } finally {
      view.hideLoading();
    }
  }

  // Updated Search Logic in AiCareerPresenter
  void filterJobs(String query) {
    if (query.isEmpty) {
      view.showRows(_allRows);
    } else {
      final filtered = _allRows.where((row) {
        final title = row.getValue('job_title')?.toString().toLowerCase() ?? "";
        return title.contains(query.toLowerCase());
      }).toList();
      
      view.showRows(filtered);
    }
  }

  @override
  void onRowTapped(JobRow row, BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => JobDetailView(row: row)),
    );
  }
}