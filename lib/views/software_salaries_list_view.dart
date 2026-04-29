import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';
import '../presenters/software_salaries_presenter.dart';
import 'softwareSalaries_viewContract.dart';

class SoftwareJobsListView extends StatefulWidget {
  const SoftwareJobsListView({super.key});

  @override
  State<SoftwareJobsListView> createState() => _SoftwareJobsListViewState();
}

class _SoftwareJobsListViewState extends State<SoftwareJobsListView> implements JobsView {
  late SoftwareSalariesPresenter presenter;
  List<JobRow> rows = [];
  bool loading = false;
  String? error;
  bool _isFilled = false;

  @override
  void initState() {
    super.initState();
    presenter = SoftwareSalariesPresenter(this); // inject this view into presenter
    presenter.loadData();
  }

  // --- JobsView contract methods ---

  @override
  void showLoading() => setState(() => loading = true);

  @override
  void hideLoading() => setState(() => loading = false);

  @override
  void showRows(List<JobRow> newRows) => setState(() => rows = newRows);

  @override
  void showError(String message) => setState(() => error = message);

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Software Engineering Salaries')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (loading) return const Center(child: CircularProgressIndicator());
    if (error != null) return Center(child: Text('Error: $error'));
    if (rows.isEmpty) return const Center(child: Text('No data found'));

    return ListView.builder(
      itemCount: rows.length,
      itemBuilder: (context, index) {
        final row = rows[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),  
          onPressed: () => presenter.onRowTapped(row, context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(row.getValue('Job Title')),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isFilled = !_isFilled;
                    });
                    presenter.onIconTapped(row, context);
                  }, // your icon action
                    child: Icon(
                      _isFilled ? Icons.bookmark : Icons.bookmark_border,
                    size: 16,
                    color: _isFilled ? Colors.blue : null,
                    ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}