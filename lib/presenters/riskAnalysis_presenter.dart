import 'dart:async';
import '../models/csvReader.dart';
import '../models/riskAnalysis_result.dart';
import '../views/riskAnalysis_view.dart';
import '../models/softwareSalaries_row.dart';

class RiskAnalysisPresenter {
  final RiskAnalysisViewContract view;

  RiskAnalysisPresenter(this.view);

  Future<List<String>> loadJobTitles() async {
    final data = await CSVReader.readCSV(CSVReader.jobsDataset);
    final keys = data.first.map((e) => e.toString()).toList();
    final rows = data.sublist(1).map((row) => JobRow(Map.fromIterables(keys, row))).toList();
    
    Set<String> uniqueTitles = {};
    for (var row in rows) {
      String jobTitle = row.getValue('job_title');
      if (jobTitle.isNotEmpty) {
        uniqueTitles.add(jobTitle);
      }
    }
    return uniqueTitles.toList();
  }

  Future<void> loadRiskAnalysisData(String selectedJobTitle) async {
    view.showLoading();

    try {
      final data = await CSVReader.readCSV(CSVReader.jobsDataset);

      final keys = data.first.map((e) => e.toString()).toList();

      final rows = data.sublist(1).map((row) {
        return JobRow(Map.fromIterables(keys, row));
      }).toList();

      Map<String, List<double>> riskByCountry = {};

      for (var row in rows) {
        String jobTitle = row.getValue('job_title');

        if (jobTitle == selectedJobTitle) {
          String country = row.getValue('country');
          double riskScore =
              double.tryParse(row.getValue('ai_risk_score')) ?? 0.0;

          riskByCountry[country] ??= [];
          riskByCountry[country]!.add(riskScore);
        }
      }

      List<RiskAnalysisResult> results = [];

      riskByCountry.forEach((country, risks) {
        double avg = risks.reduce((a, b) => a + b) / risks.length;

        results.add(RiskAnalysisResult(
          country: country,
          riskScore: avg,
        ));
      });

      view.showResults(results);
    } catch (e) {
      view.showError(e.toString());
    } finally {
      view.hideLoading();
    }
  }
}