class Reminder {
  final int? id;
  final int plantId;
  final String title;
  final DateTime dueDate;
  final int isCompleted;

  Reminder({
    this.id,
    required this.plantId,
    required this.title,
    required this.dueDate,
    this.isCompleted = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'plantId': plantId,
      'title': title,
      'dueDate': dueDate.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  factory Reminder.fromMap(
    Map<String, dynamic> map,
  ) {
    return Reminder(
      id: map['id'],
      plantId: map['plantId'],
      title: map['title'],
      dueDate: DateTime.parse(map['dueDate']),
      isCompleted: map['isCompleted'],
    );
  }
}