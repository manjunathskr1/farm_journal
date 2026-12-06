class Plant {
  final int? id;
  final String name;
  final String species;
  final String zone;
  final DateTime plantedDate;
  final String status;

  Plant({
    this.id,
    required this.name,
    required this.species,
    required this.zone,
    required this.plantedDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'zone': zone,
      'plantedDate': plantedDate.toIso8601String(),
      'status': status,
    };
  }

  factory Plant.fromMap(Map<String, dynamic> map) {
    return Plant(
      id: map['id'],
      name: map['name'],
      species: map['species'],
      zone: map['zone'],
      plantedDate: DateTime.parse(map['plantedDate']),
      status: map['status'] ?? 'Active',
    );
  }
}