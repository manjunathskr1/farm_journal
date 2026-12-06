import 'package:flutter/material.dart';

class PlantStatusCard extends StatelessWidget {
  final Future<List<Map<String, dynamic>>>
      statusCounts;

  const PlantStatusCard({
    super.key,
    required this.statusCounts,
  });

  @override
  Widget build(
      BuildContext context) {

    return FutureBuilder<
        List<Map<String, dynamic>>>(
      future: statusCounts,

      builder:
          (context, snapshot) {

        if (!snapshot.hasData) {
          return const SizedBox();
        }

        final statuses =
            snapshot.data!;

        int active = 0;
        int damaged = 0;
        int dead = 0;
        int removed = 0;

        for (final status
            in statuses) {

          final statusName =
              status['status'];

          final count =
              status['count']
                  as int;

          if (statusName ==
              'Active') {
            active = count;
          }

          if (statusName ==
              'Damaged') {
            damaged = count;
          }

          if (statusName ==
              'Dead') {
            dead = count;
          }

          if (statusName ==
              'Removed') {
            removed = count;
          }
        }

        final total =
            active +
            damaged +
            dead +
            removed;

        final survivalRate =
            total == 0
                ? 0
                : (active /
                        total) *
                    100;

       return Card(
  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(16),
  ),
          child: Padding(
            padding:
                const EdgeInsets
                    .all(12),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [

                const Text(
                  'Plant Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                    height: 8),

                ...statuses.map(
                  (status) {

                    return Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        vertical: 2,
                      ),
                      child: Text(
                        '${status['status']}: ${status['count']}',
                      ),
                    );
                  },
                ),

                const SizedBox(
                    height: 8),

                Text(
                  'Survival Rate: ${survivalRate.toStringAsFixed(1)}%',
                  style:
                      const TextStyle(
                    fontWeight:
                        FontWeight
                            .bold,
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