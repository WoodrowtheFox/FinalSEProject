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
  List<JobRow> _filteredRows = [];         // holds the filtered results
  bool loading = false;
  String? error;
  final Set<JobRow> _bookmarked = {};
  bool _isSearching = false;               // toggles the search bar
  bool _showingBookmarked = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    presenter = SoftwareSalariesPresenter(this);
    presenter.loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleBookmarked() {
    setState(() {
      _showingBookmarked = !_showingBookmarked;
      if (_showingBookmarked) {
        _filteredRows = rows.where((row) => _bookmarked.contains(row)).toList();
      } else {
        _filteredRows = List.from(rows);
      }
    });
  }

  // Filters _filteredRows by matching the query against 'Job Title'
  void _onSearchChanged(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredRows = List.from(rows);
      } else {
        _filteredRows = rows
            .where((row) => row
                .getValue('Job Title')
                .toLowerCase()
                .contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  // Toggles the search bar open/closed and resets state on close
  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _filteredRows = List.from(rows);
      }
    });
  }

  // --- JobsView contract methods ---

  @override
  void showLoading() => setState(() => loading = true);

  @override
  void hideLoading() => setState(() => loading = false);

  @override
  void showRows(List<JobRow> newRows) => setState(() {
        rows = newRows;
        _filteredRows = List.from(newRows); // keep in sync on load
      });

  @override
  void showError(String message) => setState(() => error = message);

  // --- Build ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search by job title...',
                  border: InputBorder.none,
                ),
                onChanged: _onSearchChanged,
              )
            : const Text("Software Salaries"),
        actions: [
          IconButton(
            onPressed: _toggleBookmarked, 
            icon: Icon(Icons.bookmark_border)
            ),
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (loading) return const Center(child: CircularProgressIndicator());
    if (error != null) return Center(child: Text('Error: $error'));
    if (_filteredRows.isEmpty) return const Center(child: Text('No data found'));

    return ListView.builder(
      itemCount: _filteredRows.length,
      itemBuilder: (context, index) {
        final row = _filteredRows[index];
        final isBookmarked = _bookmarked.contains(row); // uses object identity
        final jobTitle = row.getValue('Job Title');
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              fixedSize: const Size(double.infinity, 80),
              textStyle: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () => presenter.onRowTapped(row, context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Text(row.getValue('Job Title')),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isBookmarked) {
                        _bookmarked.remove(row);
                      } else {
                        _bookmarked.add(row);
                      }
                    });
                    presenter.onIconTapped(row, context);
                  },
                  child: Icon(
                    isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    size: 24,
                    color: isBookmarked ? Colors.blue : null,
                  ),
                ),
              ],
            ),
            onLongPress: () => presenter.onRowLongPressed(row, context),
          ),
        );
      },
    );
  }
}