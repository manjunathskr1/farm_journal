import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/activity.dart';

class EditActivityScreen extends StatefulWidget {
  final Activity activity;

  const EditActivityScreen({
    super.key,
    required this.activity,
  });

  @override
  State<EditActivityScreen> createState() =>
      _EditActivityScreenState();
}

class _EditActivityScreenState
    extends State<EditActivityScreen> {

  late TextEditingController
      _notesController;

  late DateTime _selectedDate;

  late String _activityType;

  final List<String> activityTypes = [
    'Planting',
    'Watering',
    'Mulching',
    'Vermicompost',
    'Bone Meal',
    'Humic Acid',
    'Neem Cake',
    'Compost',
    'Pruning',
    'Pest Control',
    'Observation',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    _notesController =
        TextEditingController(
      text: widget.activity.notes,
    );

    _selectedDate =
        widget.activity.activityDate;

    _activityType =
        widget.activity.activityType;
  }

  Future<void> _pickDate() async {

    final picked =
        await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _save() async {

    final updatedActivity =
        Activity(
      id: widget.activity.id,
      plantId:
          widget.activity.plantId,
      activityType:
          _activityType,
      activityDate:
          _selectedDate,
      notes:
          _notesController.text,
    );

    await DatabaseHelper.instance
        .updateActivity(
      updatedActivity,
    );

    if (context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Edit Activity'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [

            DropdownButtonFormField<String>(
              value: _activityType,
              items: activityTypes
                  .map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _activityType =
                      value!;
                });
              },
            ),

            const SizedBox(height: 12),

            ListTile(
              title: const Text(
                'Activity Date',
              ),
              subtitle: Text(
                _selectedDate
                    .toString()
                    .split(' ')[0],
              ),
              trailing: const Icon(
                Icons.calendar_month,
              ),
              onTap: _pickDate,
            ),

            const SizedBox(height: 12),

            TextField(
              controller:
                  _notesController,
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _save,
              child: const Text(
                'Save Changes',
              ),
            ),
          ],
        ),
      ),
    );
  }
}