import 'package:flutter/material.dart';

class ZoneSummaryCard extends StatelessWidget {
  final Future<List<Map<String, dynamic>>>
      zoneCounts;

  const ZoneSummaryCard({
    super.key,
    required this.zoneCounts,
  });

  @override
  Widget build(
      BuildContext context) {

    return FutureBuilder<
        List<Map<String, dynamic>>>(
      future: zoneCounts,

      builder:
          (context, snapshot) {

        if (!snapshot.hasData) {
          return const SizedBox();
        }

        final zones =
            snapshot.data!;

        return Card(
  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(16),
  ),
          child: Padding(
            padding:
                const EdgeInsets.all(
                    12),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [

                const Text(
                  'Zone Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                ...zones.map(
                  (zone) {

                    return Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        vertical: 2,
                      ),

                      child: Text(
                        '${zone['zone']}: ${zone['count']}',
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}