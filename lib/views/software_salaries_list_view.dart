import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';
import '../presenters/software_salaries_presenter.dart';
import 'softwareSalaries_viewContract.dart';

class SoftwareJobsListView extends StatefulWidget {
  const SoftwareJobsListView({super.key});

  @override
  State<SoftwareJobsListView> createState() => _SoftwareJobsListViewState();
}

class _SoftwareJobsListViewState extends State<SoftwareJobsListView>
    implements JobsView {
  late SoftwareSalariesPresenter presenter;
  List<JobRow> rows = [];
  List<JobRow> _filteredRows = [];
  bool loading = false;
  String? error;
  final Set<JobRow> _bookmarked = {};
  bool _isSearching = false;
  bool _showingBookmarked = false;
  final TextEditingController _searchController = TextEditingController();
  String? _locationA;
  String? _locationB;
  bool _isComparingLocations = false;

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

  // Returns a sorted, deduplicated list of all locations in the dataset
  List<String> get _allLocations {
    final locations = rows
        .map((row) => row.getValue('Location').trim())
        .where((loc) => loc.isNotEmpty)
        .toSet()
        .toList();
    locations.sort();
    return locations;
  }

  // Jobs matching locationA, sorted by salary descending
  List<JobRow> get _locationARows {
    if (_locationA == null) return [];
    return rows
        .where((row) => row.getValue('Location').trim() == _locationA)
        .toList()
      ..sort((a, b) => _parseSalary(b.getValue('Salary'))
          .compareTo(_parseSalary(a.getValue('Salary'))));
  }

  // Jobs matching locationB, sorted by salary descending
  List<JobRow> get _locationBRows {
    if (_locationB == null) return [];
    return rows
        .where((row) => row.getValue('Location').trim() == _locationB)
        .toList()
      ..sort((a, b) => _parseSalary(b.getValue('Salary'))
          .compareTo(_parseSalary(a.getValue('Salary'))));
  }

  double _parseSalary(String raw) {
    final cleaned = raw.replaceAll(RegExp(r'[^\d.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  // Opens the two-location picker dialog
  Future<void> _showLocationPicker() async {
    // Local copies so the dialog can update without touching widget state
    String? tempA = _locationA;
    String? tempB = _locationB;
    final locations = _allLocations;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Compare Two Locations'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // --- Location A dropdown ---
                  DropdownButtonFormField<String>(
                    value: tempA,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Location A',
                      border: OutlineInputBorder(),
                    ),
                    items: locations
                        .map((loc) => DropdownMenuItem(
                              value: loc,
                              child: Text(loc, overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (val) => setDialogState(() => tempA = val),
                  ),
                  const SizedBox(height: 16),
                  // --- Location B dropdown ---
                  DropdownButtonFormField<String>(
                    value: tempB,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Location B',
                      border: OutlineInputBorder(),
                    ),
                    items: locations
                        .map((loc) => DropdownMenuItem(
                              value: loc,
                              child: Text(loc, overflow: TextOverflow.ellipsis),
                            ))
                        .toList(),
                    onChanged: (val) => setDialogState(() => tempB = val),
                  ),
                  // Warning when user picks the same location twice
                  if (tempA != null && tempB != null && tempA == tempB)
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        'Please select two different locations.',
                        style: TextStyle(color: Colors.red, fontSize: 12),
                      ),
                    ),
                ],
              ),
              actions: [
                // Clear button exits comparison mode
                TextButton(
                  onPressed: () {
                    setState(() {
                      _locationA = null;
                      _locationB = null;
                      _isComparingLocations = false;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text('Clear'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  // Only enabled when two distinct locations are chosen
                  onPressed: (tempA != null &&
                          tempB != null &&
                          tempA != tempB)
                      ? () {
                          setState(() {
                            _locationA = tempA;
                            _locationB = tempB;
                            _isComparingLocations = true;
                          });
                          Navigator.pop(context);
                        }
                      : null,
                  child: const Text('Compare'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _toggleBookmarked() {
    setState(() {
      _showingBookmarked = !_showingBookmarked;
      _filteredRows = _showingBookmarked
          ? rows.where((row) => _bookmarked.contains(row)).toList()
          : List.from(rows);
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _filteredRows = query.isEmpty
          ? List.from(rows)
          : rows
              .where((row) => row
                  .getValue('Job Title')
                  .toLowerCase()
                  .contains(query.toLowerCase()))
              .toList();
    });
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _filteredRows = List.from(rows);
      }
    });
  }

  // --- JobsView contract ---

  @override
  void showLoading() => setState(() => loading = true);

  @override
  void hideLoading() => setState(() => loading = false);

  @override
  void showRows(List<JobRow> newRows) => setState(() {
        rows = newRows;
        _filteredRows = List.from(newRows);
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
            : const Text('Software Salaries'),
        actions: [
          // Location compare button — highlighted when active
          IconButton(
            tooltip: 'Compare locations',
            icon: Icon(
              Icons.compare_arrows,
              color: _isComparingLocations ? Colors.blue : null,
            ),
            onPressed: _showLocationPicker,
          ),
          IconButton(
            onPressed: _toggleBookmarked,
            icon: const Icon(Icons.bookmark_border),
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

    // Show side-by-side comparison when two locations are selected
    if (_isComparingLocations && _locationA != null && _locationB != null) {
      return _buildComparisonBody();
    }

    if (_filteredRows.isEmpty) return const Center(child: Text('No data found'));
    return _buildJobList(_filteredRows);
  }

  // Two-column layout with one location per column
  Widget _buildComparisonBody() {
    final listA = _locationARows;
    final listB = _locationBRows;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- Column A ---
        Expanded(
          child: Column(
            children: [
              _buildColumnHeader(_locationA!, listA.length, Theme.of(context).colorScheme.tertiary),
              Expanded(child: _buildJobList(listA, compact: true)),
            ],
          ),
        ),
        const VerticalDivider(width: 1, thickness: 1),
        // --- Column B ---
        Expanded(
          child: Column(
            children: [
              _buildColumnHeader(_locationB!, listB.length, Theme.of(context).colorScheme.tertiary),
              Expanded(child: _buildJobList(listB, compact: true)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildColumnHeader(String location, int count, Color color) {
    return Container(
      width: double.infinity,
      color: color.withOpacity(0.15),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            location,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
              color: color,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            '$count jobs',
            style: const TextStyle(fontSize: 11, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  // Shared list builder — compact flag reduces tile height in comparison mode
  Widget _buildJobList(List<JobRow> jobRows, {bool compact = false}) {
    if (jobRows.isEmpty) {
      return const Center(child: Text('No jobs found'));
    }

    return ListView.builder(
      itemCount: jobRows.length,
      itemBuilder: (context, index) {
        final row = jobRows[index];
        final isBookmarked = _bookmarked.contains(row);

        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 6 : 12,
            vertical: compact ? 2 : 4,
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              fixedSize: Size(double.infinity, compact ? 64 : 80),
              textStyle: TextStyle(
                fontSize: compact ? 13 : 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () => presenter.onRowTapped(row, context),
            onLongPress: () => presenter.onRowLongPressed(row, context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        row.getValue('Job Title'),
                        overflow: TextOverflow.ellipsis,
                      ),
                      // Show salary beneath the title in comparison mode
                      if (compact)
                        Text(
                          row.getValue('Salary'),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey,
                          ),
                        ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      isBookmarked
                          ? _bookmarked.remove(row)
                          : _bookmarked.add(row);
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
          ),
        );
      },
    );
  }
}