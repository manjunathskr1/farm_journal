import 'package:file_picker/file_picker.dart';
import '../models/plant.dart';
import '../models/activity.dart';
import '../models/reminder.dart';
import '../models/expense.dart';
import '../models/photo.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../database/database_helper.dart';

class BackupService {

  static Future<String> exportData() async {

    final plants =
        await DatabaseHelper.instance.getPlants();

    final expenses =
        await DatabaseHelper.instance.getExpenses();

    final activities =
        await DatabaseHelper.instance
            .getAllActivities();

    final reminders =
        await DatabaseHelper.instance
            .getAllReminders();

    final photos =
        await DatabaseHelper.instance
            .getAllPhotos();

    final backup = {

      'plants':
          plants.map(
            (e) => e.toMap(),
          ).toList(),

      'activities':
          activities.map(
            (e) => e.toMap(),
          ).toList(),

      'reminders':
          reminders.map(
            (e) => e.toMap(),
          ).toList(),

      'photos':
          photos.map(
            (e) => e.toMap(),
          ).toList(),

      'expenses':
          expenses.map(
            (e) => e.toMap(),
          ).toList(),
    };

    final jsonString =
        jsonEncode(backup);

    final directory =
        await getApplicationDocumentsDirectory();

    final file = File(
      '${directory.path}/farm_backup.json',
    );

    await file.writeAsString(
      jsonString,
    );

    return file.path;
  }

  static Future<void> importData() async {

  final result =
      await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['json'],
  );

  if (result == null) {
    return;
  }

  final file =
      File(result.files.single.path!);

  final jsonString =
      await file.readAsString();

  final backup =
      jsonDecode(jsonString);

  await DatabaseHelper.instance
      .clearAllData();

  // Plants
  for (final item in backup['plants']) {

    await DatabaseHelper.instance
        .insertPlant(
      Plant.fromMap(item),
    );
  }

  // Activities
  for (final item in backup['activities']) {

    await DatabaseHelper.instance
        .insertActivity(
      Activity.fromMap(item),
    );
  }

  // Reminders
  for (final item in backup['reminders']) {

    await DatabaseHelper.instance
        .insertReminder(
      Reminder.fromMap(item),
    );
  }

  // Expenses
  for (final item in backup['expenses']) {

    await DatabaseHelper.instance
        .insertExpense(
      Expense.fromMap(item),
    );
  }

  // Photos
  for (final item in backup['photos']) {

    await DatabaseHelper.instance
        .insertPhoto(
      PlantPhoto.fromMap(item),
    );
  }
}
}