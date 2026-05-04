import '../presenters/riskAnalysis_presenter.dart';
import '../models/riskAnalysis_result.dart';
import 'package:flutter/material.dart';

abstract class RiskAnalysisViewContract {
  void showLoading();
  void hideLoading();
  void showResults(List<RiskAnalysisResult> results);
  void showError(String message);
}

class RiskAnalysisView extends StatefulWidget {
  @override
  _RiskAnalysisViewState createState() => _RiskAnalysisViewState();
}

class _RiskAnalysisViewState extends State<RiskAnalysisView> implements RiskAnalysisViewContract {
  late RiskAnalysisPresenter presenter;
  List<RiskAnalysisResult> results =[];
  bool loading = false;
  String? error;
  String? selectedJobTitle;
  List<String> jobTitles = []; //populate with unique job titles from dataset

Future<void> _loadJobs() async {
  final jobs = await presenter.loadJobTitles();

  setState(() {
    jobTitles = jobs;
    selectedJobTitle = jobs.isNotEmpty ? jobs.first : null;
  });
}

  @override
void initState() {
  super.initState();
  presenter = RiskAnalysisPresenter(this);

  _loadJobs();
}

   // --- RiskAnalysisView contract methods ---

   void showLoading() => setState(() => loading = true);

   void hideLoading() => setState(() => loading = false);

   void showResults(List<RiskAnalysisResult> newResults) => setState(() => results = newResults);

   void showError(String message) => setState(() => error = message);

   @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: Text('AI Risk Analysis')),
    body: loading
        ? Center(child: CircularProgressIndicator())
        : error != null
            ? Center(child: Text('Error: $error'))
            : Column(
                children: [
                  // Dropdown
                  DropdownButton<String>(
                    value: jobTitles.contains(selectedJobTitle) ? selectedJobTitle : null,                    hint: Text('Select Job Title'),
                    items: jobTitles.map((job) {
                      return DropdownMenuItem<String>(
                        value: job,
                        child: Text(job),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedJobTitle = value;
                      });
                    },
                  ),

                  // Button
                  ElevatedButton(
                    onPressed: selectedJobTitle == null
                        ? null
                        : () {
                            presenter.loadRiskAnalysisData(selectedJobTitle!);
                          },
                    child: Text('Analyze Risk'),
                  ),

                  // Results List
                  Expanded(
                    child: ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final result = results[index];
                        return ListTile(
                          title: Text(result.country),
                          subtitle: Text(
                            'Risk Score: ${result.riskScore.toStringAsFixed(2)}',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
  );
}
}