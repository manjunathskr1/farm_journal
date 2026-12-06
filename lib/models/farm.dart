class Farm {
  final int? id;
  final String name;
  final double area;
  final String type;

  Farm({
    this.id,
    required this.name,
    required this.area,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'area': area,
      'type': type,
    };
  }

  factory Farm.fromMap(
      Map<String, dynamic> map) {
    return Farm(
      id: map['id'],
      name: map['name'],
      area: map['area'],
      type: map['type'],
    );
  }
}