import 'package:flutter/material.dart';

class FarmAlertsCard extends StatelessWidget {
  final Future<int> overdueReminderCount;
  final Future<int> damagedPlantCount;

  const FarmAlertsCard({
    super.key,
    required this.overdueReminderCount,
    required this.damagedPlantCount,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<int>>(
      future: Future.wait([
        overdueReminderCount,
        damagedPlantCount,
      ]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox();
        }

        final overdue = snapshot.data![0];
        final damaged = snapshot.data![1];

        if (overdue == 0 && damaged == 0) {
          return const SizedBox();
        }

        return Card(
  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(16),
  ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  '⚠ Farm Alerts',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                if (overdue > 0)
                  Text(
                    'Overdue Reminders: $overdue',
                  ),
                if (damaged > 0)
                  Text(
                    'Damaged Plants: $damaged',
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}