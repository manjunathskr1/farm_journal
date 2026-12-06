import 'package:flutter/material.dart';
import '../models/plant.dart';
import '../models/activity.dart';
import '../models/reminder.dart';
import '../database/database_helper.dart';
import 'add_activity_screen.dart';
import 'add_photo_screen.dart';
import 'add_reminder_screen.dart';
import '../models/photo.dart';
import 'dart:io';
import 'photo_view_screen.dart';
import 'edit_plant_screen.dart';
import 'edit_activity_screen.dart';

class PlantDetailScreen extends StatefulWidget {
  final Plant plant;

  const PlantDetailScreen({
    super.key,
    required this.plant,
  });

  @override
  State<PlantDetailScreen> createState() =>
      _PlantDetailScreenState();
}

class _PlantDetailScreenState
    extends State<PlantDetailScreen> {

late Future<List<Activity>> _activities;
late Future<List<Reminder>> _reminders;
late Future<List<PlantPhoto>> _photos;
late Future<int> _activityCount;
late Future<int> _reminderCount;
late Future<int> _photoCount;
late Future<String?>
    _lastActivityDate;
late Future<
    List<Map<String, dynamic>>>
    _timeline;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _activities = DatabaseHelper.instance
        .getActivitiesForPlant(widget.plant.id!);

    _reminders = DatabaseHelper.instance
        .getRemindersForPlant(widget.plant.id!);

        _photos = DatabaseHelper.instance
        .getPhotosForPlant(
            widget.plant.id!);
    _activityCount =
    DatabaseHelper.instance
        .getActivityCountForPlant(
            widget.plant.id!);

_reminderCount =
    DatabaseHelper.instance
        .getReminderCountForPlant(
            widget.plant.id!);

_photoCount =
    DatabaseHelper.instance
        .getPhotoCountForPlant(
            widget.plant.id!);

            _lastActivityDate =
    DatabaseHelper.instance
        .getLastActivityDateForPlant(
            widget.plant.id!);

_timeline =
    DatabaseHelper.instance
        .getPlantTimeline(
            widget.plant.id!);

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: Text(widget.plant.name),

  actions: [

    IconButton(
  icon: const Icon(
    Icons.delete,
  ),
  onPressed: () async {

    final shouldDelete =
        await showDialog<bool>(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            'Delete Plant?',
          ),
          content: const Text(
            'This will remove the plant and all related activities, photos and reminders.',
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                'Cancel',
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true) {

      await DatabaseHelper.instance
          .deletePlant(
        widget.plant.id!,
      );

      if (context.mounted) {
        Navigator.pop(context, true);
      }
    }
  },
),

    IconButton(
      icon: const Icon(
        Icons.edit,
      ),
      onPressed: () async {

        final result =
            await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                EditPlantScreen(
              plant: widget.plant,
            ),
          ),
        );

 if (result == true &&
    context.mounted) {

  setState(() {
    _loadData();
  });
}
      },
    ),
  ],
),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              widget.plant.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Zone: ${widget.plant.zone}',
            ),

            Text(
  widget.plant.status == 'Active'
      ? '🟢 Active'
      : widget.plant.status == 'Damaged'
          ? '🟠 Damaged'
          : widget.plant.status == 'Dead'
              ? '🔴 Dead'
              : '⚫ Removed',
  style: const TextStyle(
    fontWeight: FontWeight.bold,
  ),
),
            


            Text(
              'Planted: ${widget.plant.plantedDate.toString().split(' ')[0]}',
            ),

            const SizedBox(height: 20),

FutureBuilder<List<dynamic>>(
  future: Future.wait([
    _activityCount,
    _reminderCount,
    _photoCount,
    _lastActivityDate,
  ]),
  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const SizedBox();
    }

    final data =
        snapshot.data!;

    final activityCount =
        data[0];

    final reminderCount =
        data[1];

    final photoCount =
        data[2];

        final lastActivity =
    data[3];

    final age =
        DateTime.now()
            .difference(
              widget.plant
                  .plantedDate,
            )
            .inDays;

    return Card(
      child: Padding(
        padding:
            const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            Text(
              'Age: $age days',
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              'Activities: $activityCount',
            ),

            Text(
  'Last Activity: ${lastActivity ?? "Never"}',
),

            Text(
              'Photos: $photoCount',
            ),

            Text(
              'Reminders: $reminderCount',
            ),
          ],
        ),
      ),
    );
  },
),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AddActivityScreen(
                      plantId:
                          widget.plant.id!,
                    ),
                  ),
                );

                setState(() {
                  _loadData();
                });
              },
              child: const Text(
                'Add Activity',
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
  onPressed: () async {

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddPhotoScreen(
          plantId: widget.plant.id!,
        ),
      ),
    );

    setState(() {
      _loadData();
    });
  },
  child: const Text(
    'Add Photo',
  ),
),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        AddReminderScreen(
                      plantId:
                          widget.plant.id!,
                    ),
                  ),
                );

                setState(() {
                  _loadData();
                });
              },
              child: const Text(
                'Add Reminder',
              ),
            ),

            const SizedBox(height: 25),

const Text(
  'Activities',
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 10),

FutureBuilder<List<Activity>>(
  future: _activities,
  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final activities = snapshot.data!;

    if (activities.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          'No activities yet',
        ),
      );
    }

   return Column(
  children: activities
      .map(
        (activity) => GestureDetector(
          onLongPress: () async {

            final shouldDelete =
                await showDialog<bool>(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: const Text(
                    'Delete Activity?',
                  ),
                  content: const Text(
                    'This cannot be undone.',
                  ),
                  actions: [

                    TextButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          false,
                        );
                      },
                      child: const Text(
                        'Cancel',
                      ),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(
                          context,
                          true,
                        );
                      },
                      child: const Text(
                        'Delete',
                      ),
                    ),
                  ],
                );
              },
            );

            if (shouldDelete == true) {

              await DatabaseHelper.instance
                  .deleteActivity(
                activity.id!,
              );

              setState(() {
                _loadData();
              });
            }
          },

          child: Card(
            child: ListTile(
              leading: const Icon(
                Icons.event_note,
              ),

              title: Text(
                activity.activityType,
              ),

              subtitle: Text(
                '${activity.activityDate.toString().split(' ')[0]}\n${activity.notes}',
              ),

              onTap: () async {

                final result =
                    await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        EditActivityScreen(
                      activity: activity,
                    ),
                  ),
                );

                if (result == true) {
                  setState(() {
                    _loadData();
                  });
                }
              },
            ),
          ),
        ),
      )
      .toList(),
  );
  },
),


//Add reminders
const SizedBox(height: 25),

const Text(
  'Reminders',
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 10),

FutureBuilder<List<Reminder>>(
  future: _reminders,
  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final reminders = snapshot.data!;

    if (reminders.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(8),
        child: Text(
          'No reminders yet',
        ),
      );
    }

    return Column(
      children: reminders.map((reminder) {

      return Card(
  child: ListTile(
    onTap: () async {

      final updatedReminder =
          Reminder(
        id: reminder.id,
        plantId: reminder.plantId,
        title: reminder.title,
        dueDate: reminder.dueDate,
        isCompleted:
            reminder.isCompleted == 1
                ? 0
                : 1,
      );

      await DatabaseHelper.instance
          .updateReminder(
        updatedReminder,
      );

      setState(() {
        _loadData();
      });
    },

    leading: Icon(
      reminder.isCompleted == 1
          ? Icons.check_circle
          : Icons.notifications,
    ),

    title: Text(
      reminder.title,
      style: TextStyle(
        decoration:
            reminder.isCompleted == 1
                ? TextDecoration.lineThrough
                : null,
      ),
    ),

    subtitle: Text(
      reminder.dueDate
          .toString()
          .split(' ')[0],
    ),
  ),
);

      }).toList(),
    );
  },
),


const SizedBox(height: 25),

const Text(
  'Photo Timeline',
  style: TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  ),
),

const SizedBox(height: 25),

const Text(
  'Plant Timeline',
  style: TextStyle(
    fontSize: 18,
    fontWeight:
        FontWeight.bold,
  ),
),

const SizedBox(height: 10),

FutureBuilder<
    List<Map<String, dynamic>>>(
  future: _timeline,

  builder:
      (context, snapshot) {

    if (!snapshot.hasData) {
      return const SizedBox();
    }

    final timeline =
        snapshot.data!;

    if (timeline.isEmpty) {
      return const Text(
        'No timeline yet',
      );
    }

    return Column(
      children:
          timeline.map((item) {

        return Card(
          child: ListTile(
            leading: const Icon(
              Icons.timeline,
            ),

            title: Text(
              item['title'],
            ),

            subtitle: Text(
              '${item['type']} • ${(item['date'] as DateTime).toString().split(' ')[0]}',
            ),
          ),
        );

      }).toList(),
    );
  },
),

const SizedBox(height: 10),

FutureBuilder<List<PlantPhoto>>(
  future: _photos,
  builder: (context, snapshot) {

    if (!snapshot.hasData) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    final photos = snapshot.data!;

    if (photos.isEmpty) {
      return const Text(
        'No photos yet',
      );
    }

    return Column(
      children: photos.map((photo) {

        return GestureDetector(
  onLongPress: () async {

    final shouldDelete =
        await showDialog<bool>(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            'Delete Photo?',
          ),
          content: const Text(
            'This cannot be undone.',
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                'Cancel',
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );

    if (shouldDelete == true) {

      await DatabaseHelper.instance
          .deletePhoto(
        photo.id!,
      );

      setState(() {
        _loadData();
      });
    }
  },

  child: Card(
    margin: const EdgeInsets.symmetric(
      vertical: 8,
    ),
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          GestureDetector(
            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      PhotoViewScreen(
                    imagePath:
                        photo.photoPath,
                  ),
                ),
              );
            },
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(8),
              child: Image.file(
                File(photo.photoPath),
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    alignment:
                        Alignment.center,
                    child: const Text(
                      'Image not found',
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            photo.photoDate
                .toString()
                .split(' ')[0],
            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            photo.notes,
          ),
        ],
      ),
    ),
  ),
);

      }).toList(),
    );
  },
),

          ],
        ),
      ),
    );
  }
}