import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';

class JobDetailView extends StatelessWidget {
  final JobRow row;

  const JobDetailView({super.key, required this.row});

  @override
  Widget build(BuildContext context) {
    final entries = row.data.entries.toList();

    return Scaffold(
      appBar: AppBar(title: Text(row.getValue('Job Title'))),
      body: ListView.builder(
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          return ListTile(
            title: Text(entry.key.toString()),
            subtitle: Text(entry.value.toString()),
          );
        },
      ),
    );
  }
}