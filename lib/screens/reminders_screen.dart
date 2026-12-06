import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/reminder.dart';

class RemindersScreen
    extends StatefulWidget {

  const RemindersScreen({
    super.key,
  });

  @override
  State<RemindersScreen>
      createState() =>
          _RemindersScreenState();
}

class _RemindersScreenState
    extends State<RemindersScreen> {

  late Future<List<Map<String, dynamic>>>
    _reminders;

  @override
  void initState() {
    super.initState();

    _loadReminders();
  }

  void _loadReminders() {

    _reminders =
    DatabaseHelper.instance
        .getPendingRemindersWithPlant();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Upcoming Reminders',
        ),
      ),

      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _reminders,

        builder:
            (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final reminders =
              snapshot.data!;

          if (reminders.isEmpty) {
            return const Center(
              child: Text(
                'No pending reminders',
              ),
            );
          }

          return ListView.builder(
            itemCount:
                reminders.length,

            itemBuilder:
                (context, index) {

              final reminder =
    reminders[index];

        final dueDate =
    DateTime.parse(
      reminder['dueDate'],
    );

final today = DateTime.now();

final isOverdue =
    dueDate.isBefore(
      DateTime(
        today.year,
        today.month,
        today.day,
      ),
    );



              return Card(
                child: ListTile(

                  leading:
                       Icon(
                    Icons.notifications,
                    color: isOverdue
      ? Colors.red
      : null,
                  ),

                 title: Text(
  isOverdue
      ? '🔴 ${reminder['title']}'
      : reminder['title'],
),

subtitle: Text(
  '${isOverdue ? "OVERDUE\n" : ""}'
  'Plant: ${reminder['plantName']}\n'
  'Due: ${reminder['dueDate'].toString().split('T')[0]}',
),

                  onTap: () async {

                   final updated =
    Reminder(
  id:
      reminder['id'],
  plantId:
      reminder['plantId'],
  title:
      reminder['title'],
  dueDate:
      DateTime.parse(
        reminder['dueDate'],
      ),
  isCompleted:
      1,
);

                    await DatabaseHelper
                        .instance
                        .updateReminder(
                      updated,
                    );

                    setState(() {
                      _loadReminders();
                    });
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}