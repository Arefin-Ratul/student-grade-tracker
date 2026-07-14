import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';

/// Displays a summary of all subjects: count, average mark, overall grade.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<SubjectProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Text(
                'Results Summary',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),

              // Total subjects card
              _SummaryCard(
                icon: Icons.library_books,
                label: 'Total Subjects',
                value: provider.totalSubjects.toString(),
              ),
              const SizedBox(height: 16),

              // Average mark card
              _SummaryCard(
                icon: Icons.analytics,
                label: 'Average Mark',
                value: provider.totalSubjects > 0
                    ? provider.averageMark.toStringAsFixed(1)
                    : '—',
              ),
              const SizedBox(height: 16),

              // Overall grade card
              _SummaryCard(
                icon: Icons.emoji_events,
                label: 'Overall Grade',
                value: provider.totalSubjects > 0
                    ? provider.overallGrade
                    : '—',
              ),
              const SizedBox(height: 32),

              // Passing subjects info
              if (provider.totalSubjects > 0)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          color: theme.colorScheme.primary,
                          size: 28,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            '${provider.passingSubjects.length} of '
                            '${provider.totalSubjects} subjects passing',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// A reusable card widget for displaying a single summary stat.
class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _SummaryCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: theme.colorScheme.primary.withAlpha(30),
              child: Icon(
                icon,
                color: theme.colorScheme.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
