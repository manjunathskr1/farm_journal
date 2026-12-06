import 'package:flutter_test/flutter_test.dart';

import 'package:farm_journal/data/zones.dart';
import 'package:farm_journal/models/plant.dart';

void main() {
  test('Plant survives a toMap/fromMap round trip', () {
    final plant = Plant(
      id: 1,
      name: 'Mango',
      species: 'Mangifera indica',
      zone: farmZones.first,
      plantedDate: DateTime(2025, 6, 1),
      status: 'Active',
    );

    final copy = Plant.fromMap(plant.toMap());

    expect(copy.id, 1);
    expect(copy.name, 'Mango');
    expect(copy.zone, farmZones.first);
    expect(copy.plantedDate, DateTime(2025, 6, 1));
    expect(copy.status, 'Active');
  });

  test('Plant.fromMap defaults a missing status to Active', () {
    final copy = Plant.fromMap({
      'id': 2,
      'name': 'Teak',
      'species': 'Tectona grandis',
      'zone': 'North Rocky',
      'plantedDate': '2025-06-01T00:00:00.000',
      'status': null,
    });

    expect(copy.status, 'Active');
  });
}
