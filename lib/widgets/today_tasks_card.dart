import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../screens/plant_detail_screen.dart';

class TodayTasksCard
    extends StatelessWidget {

  final Future<
      List<Map<String, dynamic>>>
      todayTasks;

  final VoidCallback
      onRefresh;

  const TodayTasksCard({
    super.key,
    required this.todayTasks,
    required this.onRefresh,
  });

  @override
  Widget build(
      BuildContext context) {

    return FutureBuilder<
        List<Map<String, dynamic>>>(
      future: todayTasks,

      builder:
          (context, snapshot) {

        if (!snapshot.hasData) {
          return const SizedBox();
        }

        final tasks =
            snapshot.data!;

        if (tasks.isEmpty) {
          return const SizedBox();
        }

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
                  '📅 Today\'s Tasks',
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

                ...tasks.map(
                  (task) {

                    return ListTile(
                      contentPadding:
                          EdgeInsets
                              .zero,

                      leading:
                          const Icon(
                        Icons.task_alt,
                        color:
                            Colors.green,
                      ),

                      title: Text(
                        task['title'],
                      ),

                      subtitle:
                          Text(
                        task[
                            'plantName'],
                      ),

                      onTap:
                          () async {

                        final plant =
                            await DatabaseHelper
                                .instance
                                .getPlantById(
                          task[
                              'plantId'],
                        );

                        if (!context
                                .mounted ||
                            plant ==
                                null) {
                          return;
                        }

                        await Navigator
                            .push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) =>
                                    PlantDetailScreen(
                              plant:
                                  plant,
                            ),
                          ),
                        );

                        onRefresh();
                      },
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