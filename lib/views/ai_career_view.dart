import 'package:flutter/material.dart';
import '../presenters/ai_career_presenter.dart';
import '../models/softwareSalaries_row.dart';
import '../views/softwareSalaries_viewContract.dart';

class JobSearchScreen extends StatefulWidget {
  const JobSearchScreen({super.key});

  @override
  State<JobSearchScreen> createState() => _JobSearchScreenState();
}

class _JobSearchScreenState extends State<JobSearchScreen> implements JobsView {
  late AiCareerPresenter _presenter;
  List<JobRow> _displayedRows = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _presenter = AiCareerPresenter(this);
    _presenter.loadData();
  }

  // --- JobsView Interface Methods ---
  @override
  void showLoading() => setState(() => _isLoading = true);
  @override
  void hideLoading() => setState(() => _isLoading = false);
  @override
  void showRows(List<JobRow> rows) => setState(() => _displayedRows = rows);
  @override
  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Job Search')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search Job Titles...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => _presenter.filterJobs(value),
            ),
          ),
          _isLoading 
            ? const Center(child: CircularProgressIndicator())
            : Expanded(
                child: ListView.builder(
                  itemCount: _displayedRows.length,
                  itemBuilder: (context, index) {
                    final job = _displayedRows[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        title: Text(
                          job.getValue('Job Title'),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Exp: ${job.getValue('experience_level')}"),
                            Text("Edu: ${job.getValue('education_level')}"),
                            Text(
                              "Salary: \$${job.getValue('salary')}",
                              style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _presenter.onRowTapped(job, context),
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