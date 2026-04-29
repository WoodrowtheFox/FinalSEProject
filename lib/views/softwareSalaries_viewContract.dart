import '../models/softwareSalaries_row.dart';
import 'package:flutter/material.dart';

abstract class JobsView {
  void showLoading();
  void hideLoading();
  void showRows(List<JobRow> rows);
  void showError(String message);
}

abstract class JobsPresenter {
  void loadData();
  void onRowTapped(JobRow row, BuildContext context);
}