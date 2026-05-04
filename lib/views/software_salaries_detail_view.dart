import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';

class JobDetailView extends StatelessWidget {
  final JobRow row;

  const JobDetailView({super.key, required this.row});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Try to find the title using both common key formats
    final String jobTitle = row.getValue('job_title').isNotEmpty 
        ? row.getValue('job_title') 
        : row.getValue('Job Title');

    // Filter the list so we don't repeat the Job Title in the list entries
    final entries = row.data.entries
        .where((e) => e.key.toString().toLowerCase() != 'job_title' && 
                      e.key.toString().toLowerCase() != 'job title')
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'), // Keep the top bar clean
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Persistent Header: The Job Name stays at the top of the body
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24.0),
            color: colorScheme.secondary.withValues(alpha: 0.5), 
            child: Text(
              jobTitle.isEmpty ? "Unknown Job Position" : jobTitle,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary, 
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Divider(height: 0),
          
          // The rest of the data in a list
          Expanded(
            child: ListView.builder(
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                return ListTile(
                  leading: Icon(Icons.info_outline, size: 20, color: colorScheme.primary),
                  title: Text(
                    _formatKey(entry.key.toString()),
                    style: TextStyle(fontSize: 14, color: colorScheme.onSurface.withValues(alpha: 0.6)),
                  ),
                  subtitle: Text(
                    entry.value.toString(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: colorScheme.onSurface),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Makes 'job_title' look like 'Job Title' in the UI
  String _formatKey(String key) {
    return key.replaceAll('_', ' ').split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }).join(' ');
  }
}