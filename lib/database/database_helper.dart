  import 'package:path/path.dart';
  import 'package:sqflite/sqflite.dart';
  import '../models/plant.dart';
  import '../models/activity.dart';
  import '../models/photo.dart';
  import '../models/reminder.dart';
  import '../models/expense.dart';

  class DatabaseHelper {
    static final DatabaseHelper instance = DatabaseHelper._init();

    static Database? _database;

    DatabaseHelper._init();

    Future<int> insertActivity(Activity activity) async {
    final db = await database;

    return await db.insert(
      'activities',
      activity.toMap(),
    );
  }

  Future<int> insertPhoto(
    PlantPhoto photo,
  ) async {
    final db = await database;

    return await db.insert(
      'photos',
      photo.toMap(),
    );
  }

  Future<List<PlantPhoto>>
      getPhotosForPlant(
    int plantId,
  ) async {

    final db = await database;

    final result = await db.query(
      'photos',
      where: 'plantId = ?',
      whereArgs: [plantId],
      orderBy: 'photoDate DESC',
    );

    return result
        .map((e) => PlantPhoto.fromMap(e))
        .toList();
  }

  //Total Plants
  Future<int> getPlantCount() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM plants',
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  //Total Activities
  Future<int> getActivityCount() async {
    final db = await database;

    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM activities',
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  //Zone Counts
  Future<List<Map<String, dynamic>>> getZoneCounts() async {
    final db = await database;

    return await db.rawQuery('''
      SELECT zone, COUNT(*) as count
      FROM plants
      GROUP BY zone
      ORDER BY count DESC
    ''');
  }

  Future<List<Map<String, dynamic>>>
      getExpenseCategoryTotals() async {

    final db = await database;

    return await db.rawQuery('''
      SELECT
        category,
        SUM(amount) as total
      FROM expenses
      GROUP BY category
      ORDER BY total DESC
    ''');
  }

  Future<int> getOverdueReminderCount() async {

    final db = await database;

    final today =
        DateTime.now()
            .toIso8601String();

    final result =
        await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM reminders
      WHERE isCompleted = 0
      AND dueDate < ?
      ''',
      [today],
    );

    return Sqflite.firstIntValue(
            result) ??
        0;
  }

  Future<int> getDamagedPlantCount()
      async {

    final db = await database;

    final result =
        await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM plants
      WHERE status = ?
      ''',
      ['Damaged'],
    );

    return Sqflite.firstIntValue(
            result) ??
        0;
  }

  //Get plant status count
  Future<List<Map<String, dynamic>>>
      getPlantStatusCounts() async {

    final db = await database;

    return await db.rawQuery('''
      SELECT
        status,
        COUNT(*) as count
      FROM plants
      GROUP BY status
      ORDER BY count DESC
    ''');
  }

  //Adding reminders
  Future<int> insertReminder(
    Reminder reminder,
  ) async {

    final db = await database;

    return await db.insert(
      'reminders',
      reminder.toMap(),
    );
  }

  Future<List<Reminder>>
      getRemindersForPlant(
    int plantId,
  ) async {

    final db = await database;

    final result = await db.query(
      'reminders',
      where: 'plantId = ?',
      whereArgs: [plantId],
      orderBy: 'isCompleted ASC, dueDate ASC',
    );

    return result
        .map((e) => Reminder.fromMap(e))
        .toList();
  }

  Future<List<Reminder>>
      getAllPendingReminders() async {

    final db = await database;

    final result = await db.query(
      'reminders',
      where: 'isCompleted = ?',
      whereArgs: [0],
      orderBy: 'dueDate ASC',
    );

    return result
        .map(
          (e) => Reminder.fromMap(e),
        )
        .toList();
  }

  Future<List<Map<String, dynamic>>>
      getTodayReminders() async {

    final db = await database;

    final today = DateTime.now();

    final todayString =
        DateTime(
          today.year,
          today.month,
          today.day,
        ).toIso8601String();

    final tomorrowString =
        DateTime(
          today.year,
          today.month,
          today.day + 1,
        ).toIso8601String();

    return await db.rawQuery('''
      SELECT
        reminders.*,
        plants.name AS plantName
      FROM reminders
      INNER JOIN plants
        ON reminders.plantId = plants.id
      WHERE reminders.isCompleted = 0
        AND reminders.dueDate >= ?
        AND reminders.dueDate < ?
      ORDER BY reminders.dueDate
    ''', [
      todayString,
      tomorrowString,
    ]);
  }


  Future<List<Map<String, dynamic>>>
      getPendingRemindersWithPlant() async {

    final db = await database;

    return await db.rawQuery('''
      SELECT
        reminders.*,
        plants.name as plantName
      FROM reminders
      INNER JOIN plants
        ON reminders.plantId = plants.id
      WHERE reminders.isCompleted = 0
      ORDER BY reminders.dueDate ASC
    ''');
  }

  //Update:
  Future<int> updatePlant(
    Plant plant,
  ) async {

    final db = await database;

    return await db.update(
      'plants',
      plant.toMap(),
      where: 'id = ?',
      whereArgs: [plant.id],
    );
  }

  //Add expense
  Future<int> insertExpense(
    Expense expense,
  ) async {

    final db = await database;

    return await db.insert(
      'expenses',
      expense.toMap(),
    );
  }

  Future<Plant?> getPlantById(
      int id) async {

    final db = await database;

    final result = await db.query(
      'plants',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return Plant.fromMap(
      result.first,
    );
  }



  //Activities
  Future<List<Activity>>
      getAllActivities() async {

    final db = await database;

    final result =
        await db.query('activities');

    return result
        .map(
          (e) => Activity.fromMap(e),
        )
        .toList();
  }

  Future<int> getActivityCountForPlant(
      int plantId) async {

    final db = await database;

    final result =
        await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM activities
      WHERE plantId = ?
      ''',
      [plantId],
    );

    return Sqflite.firstIntValue(
            result) ??
        0;
  }

  Future<String?> getLastActivityDateForPlant(
      int plantId) async {

    final db = await database;

    final result =
        await db.rawQuery(
      '''
      SELECT activityDate
      FROM activities
      WHERE plantId = ?
      ORDER BY activityDate DESC
      LIMIT 1
      ''',
      [plantId],
    );

    if (result.isEmpty) {
      return null;
    }

    return result.first[
        'activityDate'] as String;
  }

  //Reminders
  Future<List<Reminder>>
      getAllReminders() async {

    final db = await database;

    final result =
        await db.query('reminders');

    return result
        .map(
          (e) => Reminder.fromMap(e),
        )
        .toList();
  }

  Future<int> getReminderCountForPlant(
      int plantId) async {

    final db = await database;

    final result =
        await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM reminders
      WHERE plantId = ?
      ''',
      [plantId],
    );

    return Sqflite.firstIntValue(
            result) ??
        0;
  }

  //Photos
  Future<List<PlantPhoto>>
      getAllPhotos() async {

    final db = await database;

    final result =
        await db.query('photos');

    return result
        .map(
          (e) => PlantPhoto.fromMap(e),
        )
        .toList();
  }

  Future<int> getPhotoCountForPlant(
      int plantId) async {

    final db = await database;

    final result =
        await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM photos
      WHERE plantId = ?
      ''',
      [plantId],
    );

    return Sqflite.firstIntValue(
            result) ??
        0;
  }

  //Clear all data
  Future<void> clearAllData() async {

    final db = await database;

    await db.delete('activities');
    await db.delete('reminders');
    await db.delete('photos');
    await db.delete('expenses');
    await db.delete('plants');
  }

  Future<List<Expense>>
      getExpenses() async {

    final db = await database;

    final result = await db.query(
      'expenses',
      orderBy: 'expenseDate DESC',
    );

    return result
        .map((e) => Expense.fromMap(e))
        .toList();
  }

  Future<Map<String, int>>
      getStatusCounts() async {

    final db = await database;

    final result =
        await db.rawQuery('''
      SELECT status,
            COUNT(*) as count
      FROM plants
      GROUP BY status
    ''');

    final Map<String, int> counts = {};

    for (final row in result) {
      counts[row['status'] as String] =
          row['count'] as int;
    }

    return counts;
  }

  Future<double>
      getTotalExpenses() async {

    final db = await database;

    final result = await db.rawQuery(
      '''
      SELECT SUM(amount) as total
      FROM expenses
      ''',
    );

    final value =
        result.first['total'];

    if (value == null) {
      return 0;
    }

    return (value as num).toDouble();
  }

  Future<int> getExpenseCount() async {

    final db = await database;

    final result = await db.rawQuery(
      '''
      SELECT COUNT(*) as count
      FROM expenses
      ''',
    );

    return Sqflite.firstIntValue(result) ?? 0;
  }

  //Update Reminder

  Future<int> updateReminder(
    Reminder reminder,
  ) async {

    final db = await database;

    return await db.update(
      'reminders',
      reminder.toMap(),
      where: 'id = ?',
      whereArgs: [reminder.id],
    );
  }

  Future<List<Map<String, dynamic>>>
      getExpenseTotalsByCategory() async {

    final db = await database;

    return await db.rawQuery(
      '''
      SELECT
        category,
        SUM(amount) as total
      FROM expenses
      GROUP BY category
      ORDER BY total DESC
      ''',
    );
  }

  Future<List<Activity>> getActivitiesForPlant(
    int plantId,
  ) async {
    final db = await database;

    final result = await db.query(
      'activities',
      where: 'plantId = ?',
      whereArgs: [plantId],
      orderBy: 'activityDate DESC',
    );

    return result
        .map((e) => Activity.fromMap(e))
        .toList();
  }

    Future<Database> get database async {
      if (_database != null) {
        return _database!;
      }

      _database = await _initDB();
      return _database!;
    }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'farm_journal.db');

    return await openDatabase(
      path,
      version: 6, // Increment version from 5 to 6
      onCreate: _createDB,
      onUpgrade: _onUpgrade,
  );
}
     /* onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 6) {
    try {
      await db.execute(
        'ALTER TABLE plants ADD COLUMN zone TEXT'
      );
    } catch (e) {
      print('Zone column already exists');
    }
  }
      }, */

    Future _createDB(Database db, int version) async {

    await db.execute('''
      CREATE TABLE plants(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    species TEXT NOT NULL,
    zone TEXT NOT NULL,
    plantedDate TEXT NOT NULL,
    status TEXT NOT NULL
  )
    ''');

    await db.execute('''
      CREATE TABLE activities(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        plantId INTEGER NOT NULL,
        activityType TEXT NOT NULL,
        activityDate TEXT NOT NULL,
        notes TEXT
      )
    ''');
    
    await db.execute('''
    CREATE TABLE photos(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      plantId INTEGER NOT NULL,
      photoPath TEXT NOT NULL,
      photoDate TEXT NOT NULL,
      notes TEXT
    )
    ''');

    await db.execute('''
    CREATE TABLE reminders(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      plantId INTEGER NOT NULL,
      title TEXT NOT NULL,
      dueDate TEXT NOT NULL,
      isCompleted INTEGER NOT NULL
    )
  ''');

  await db.execute('''
    CREATE TABLE expenses(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      plantId INTEGER,
      category TEXT NOT NULL,
      amount REAL NOT NULL,
      notes TEXT,
      expenseDate TEXT NOT NULL
    )
  ''');
  }

  Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {

    if (oldVersion < 5) {

      await db.execute('''
        ALTER TABLE plants
        ADD COLUMN status TEXT
      ''');

      await db.execute('''
        UPDATE plants
        SET status = 'Active'
        WHERE status IS NULL
      ''');
    }

    if (oldVersion < 6) {
  try {
    await db.execute(
      'ALTER TABLE plants ADD COLUMN zone TEXT'
    );
  } catch (_) {}
}
  }

  Future<int> deletePhoto(
    int photoId,
  ) async {

    final db = await database;

    return await db.delete(
      'photos',
      where: 'id = ?',
      whereArgs: [photoId],
    );
  }

  Future<int> updateActivity(
    Activity activity,
  ) async {

    final db = await database;

    return await db.update(
      'activities',
      activity.toMap(),
      where: 'id = ?',
      whereArgs: [activity.id],
    );
  }

  Future<int> deleteActivity(
    int activityId,
  ) async {

    final db = await database;

    return await db.delete(
      'activities',
      where: 'id = ?',
      whereArgs: [activityId],
    );
  }

    Future<int> insertPlant(Plant plant) async {
      final db = await database;

      return await db.insert(
        'plants',
        plant.toMap(),
      );
    }

    Future<void> deletePlant(
    int plantId,
  ) async {

    final db = await database;

    await db.delete(
      'activities',
      where: 'plantId = ?',
      whereArgs: [plantId],
    );

    await db.delete(
      'photos',
      where: 'plantId = ?',
      whereArgs: [plantId],
    );

    await db.delete(
      'reminders',
      where: 'plantId = ?',
      whereArgs: [plantId],
    );

    await db.delete(
      'plants',
      where: 'id = ?',
      whereArgs: [plantId],
    );
  }

    Future<List<Plant>> getPlants() async {
      final db = await database;

      final result = await db.query(
        'plants',
        orderBy: 'id DESC',
      );

      return result.map((e) => Plant.fromMap(e)).toList();
    }

  Future<List<Plant>>
      getActivePlants() async {

    final db = await database;

    final result =
        await db.query(
      'plants',
      where:
          'status != ? AND status != ?',
      whereArgs: [
        'Dead',
        'Removed',
      ],
      orderBy: 'name DESC',
    );

    return result
        .map(
          (e) => Plant.fromMap(e),
        )
        .toList();
  }

  Future<List<Plant>> getArchivedPlants() async {

    final db = await database;

    final result = await db.query(
      'plants',
      where:
          'status = ? OR status = ?',
      whereArgs: [
        'Dead',
        'Removed',
      ],
      orderBy: 'id DESC',
    );

    return result
        .map(
          (e) => Plant.fromMap(e),
        )
        .toList();
  }

  Future<List<Map<String, dynamic>>>
      getPlantTimeline(
          int plantId) async {

    final activities =
        await getActivitiesForPlant(
            plantId);

    final reminders =
        await getRemindersForPlant(
            plantId);

    final photos =
        await getPhotosForPlant(
            plantId);

    List<Map<String, dynamic>>
        timeline = [];

    for (final activity
        in activities) {

      timeline.add({
        'date':
            activity.activityDate,
        'type':
            'Activity',
        'title':
            activity.activityType,
      });
    }

    for (final reminder
        in reminders) {

      timeline.add({
        'date':
            reminder.dueDate,
        'type':
            'Reminder',
        'title':
            reminder.title,
      });
    }

    for (final photo
        in photos) {

      timeline.add({
        'date':
            photo.photoDate,
        'type':
            'Photo',
        'title':
            'Photo Added',
      });
    }

    timeline.sort(
      (a, b) =>
          (b['date'] as DateTime)
              .compareTo(
        a['date']
            as DateTime,
      ),
    );

    return timeline;
  }

  }