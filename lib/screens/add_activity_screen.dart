import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/activity.dart';

class AddActivityScreen extends StatefulWidget {
  final int plantId;

  const AddActivityScreen({
    super.key,
    required this.plantId,
  });

  @override
  State<AddActivityScreen> createState() =>
      _AddActivityScreenState();
}

class _AddActivityScreenState
    extends State<AddActivityScreen> {

  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();

  String _activityType = 'Watering';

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

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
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

  Future<void> _saveActivity() async {
    final activity = Activity(
      plantId: widget.plantId,
      activityType: _activityType,
      activityDate: _selectedDate,
      notes: _notesController.text,
    );

    await DatabaseHelper.instance
        .insertActivity(activity);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Activity'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            DropdownButtonFormField<String>(
              value: _activityType,
              items: activityTypes.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _activityType = value!;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Activity Type',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            ListTile(
              title: const Text('Activity Date'),
              subtitle: Text(
                _selectedDate
                    .toString()
                    .split(' ')[0],
              ),
              trailing:
                  const Icon(Icons.calendar_month),
              onTap: _pickDate,
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Notes',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _saveActivity,
              child: const Text('Save Activity'),
            ),
          ],
        ),
      ),
    );
  }
}