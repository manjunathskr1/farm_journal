class Activity {
  final int? id;
  final int plantId;
  final String activityType;
  final DateTime activityDate;
  final String notes;

  Activity({
    this.id,
    required this.plantId,
    required this.activityType,
    required this.activityDate,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'plantId': plantId,
      'activityType': activityType,
      'activityDate': activityDate.toIso8601String(),
      'notes': notes,
    };
  }

  factory Activity.fromMap(Map<String, dynamic> map) {
    return Activity(
      id: map['id'],
      plantId: map['plantId'],
      activityType: map['activityType'],
      activityDate: DateTime.parse(map['activityDate']),
      notes: map['notes'],
    );
  }
}