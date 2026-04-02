import 'package:flutter/material.dart';

class SleepEnvironmentCard extends StatelessWidget {
  const SleepEnvironmentCard({required this.correlationMessage, super.key});

  final String correlationMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sleep vs Environment', style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            Text(correlationMessage, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
