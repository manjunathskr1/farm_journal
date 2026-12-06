class PlantPhoto {
  final int? id;
  final int plantId;
  final String photoPath;
  final DateTime photoDate;
  final String notes;

  PlantPhoto({
    this.id,
    required this.plantId,
    required this.photoPath,
    required this.photoDate,
    required this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'plantId': plantId,
      'photoPath': photoPath,
      'photoDate': photoDate.toIso8601String(),
      'notes': notes,
    };
  }

  factory PlantPhoto.fromMap(
      Map<String, dynamic> map) {
    return PlantPhoto(
      id: map['id'],
      plantId: map['plantId'],
      photoPath: map['photoPath'],
      photoDate:
          DateTime.parse(map['photoDate']),
      notes: map['notes'] ?? '',
    );
  }
}