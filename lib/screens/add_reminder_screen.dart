import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/reminder.dart';

class AddReminderScreen extends StatefulWidget {
  final int plantId;

  const AddReminderScreen({
    super.key,
    required this.plantId,
  });

  @override
  State<AddReminderScreen> createState() =>
      _AddReminderScreenState();
}

class _AddReminderScreenState
    extends State<AddReminderScreen> {

  final _titleController =
      TextEditingController();

  DateTime _dueDate = DateTime.now();

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        _dueDate = picked;
      });
    }
  }

  Future<void> _saveReminder() async {

    if (_titleController.text.isEmpty) {
      return;
    }

    final reminder = Reminder(
      plantId: widget.plantId,
      title: _titleController.text,
      dueDate: _dueDate,
    );

    await DatabaseHelper.instance
        .insertReminder(reminder);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Reminder',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: _titleController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Reminder Title',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              title: const Text(
                'Due Date',
              ),
              subtitle: Text(
                _dueDate
                    .toString()
                    .split(' ')[0],
              ),
              trailing: const Icon(
                Icons.calendar_month,
              ),
              onTap: _pickDate,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _saveReminder,
              child: const Text(
                'Save Reminder',
              ),
            ),
          ],
        ),
      ),
    );
  }
}