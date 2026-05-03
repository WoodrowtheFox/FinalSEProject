import 'package:flutter/material.dart';
import '../models/softwareSalaries_row.dart';

class SkillDemandScreen extends StatelessWidget {
  final List<JobRow> allJobs;

  const SkillDemandScreen({super.key, required this.allJobs});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Group by skill and calculate average demand score
    final Map<String, List<int>> skillGroups = {};
    for (var job in allJobs) {
      final skill = job.getValue('primary_skill');
      final score = int.tryParse(job.getValue('skill_demand_score')) ?? 0;
      if (skill.isNotEmpty) {
        skillGroups.putIfAbsent(skill, () => []).add(score);
      }
    }

    // Convert to a list of Map entries and sort by average score
    final sortedSkills = skillGroups.entries.map((entry) {
      final avgScore = entry.value.reduce((a, b) => a + b) / entry.value.length;
      return {'name': entry.key, 'score': avgScore};
    }).toList()
      ..sort((a, b) => (b['score'] as double).compareTo(a['score'] as double));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Demand Analysis'),
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
      ),
      body: ListView.builder(
        itemCount: sortedSkills.length,
        itemBuilder: (context, index) {
          final skillName = sortedSkills[index]['name'] as String;
          final avgScore = sortedSkills[index]['score'] as double;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: colorScheme.secondary.withValues(alpha: 0.3),
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                skillName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: colorScheme.onSurface,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    "Demand Score: ${avgScore.toStringAsFixed(1)} / 100",
                    style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  // Progress bar representing the 0-100 score
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: avgScore / 100,
                      minHeight: 8,
                      backgroundColor: colorScheme.onSurface.withValues(alpha: 0.1),
                      color: colorScheme.primary,
                    ),
                  ),
                ],
              ),
              trailing: Icon(Icons.chevron_right, color: colorScheme.primary),
              onTap: () => _showRelatedJobs(context, skillName),
            ),
          );
        },
      ),
    );
  }

  void _showRelatedJobs(BuildContext context, String skill) {
    final relatedJobs = allJobs.where((j) => j.getValue('primary_skill') == skill).toList();
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.onSurface.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Openings for $skill",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.primary),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: relatedJobs.length,
                itemBuilder: (context, i) {
                  final job = relatedJobs[i];
                  return ListTile(
                    title: Text(
                      job.getValue('job_title'),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Salary: \$${job.getValue('salary')} • ${job.getValue('experience_level')}"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}