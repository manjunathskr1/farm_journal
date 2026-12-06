import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/plant.dart';
import 'plant_detail_screen.dart';

class ZonePlantsScreen extends StatelessWidget {
  final String zoneName;

  const ZonePlantsScreen({
    super.key,
    required this.zoneName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(zoneName),
      ),
      body: FutureBuilder<List<Plant>>(
        future: DatabaseHelper.instance.getPlants(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final plants = snapshot.data!
              .where(
                (p) =>
                    p.zone == zoneName,
              )
              .toList();

          if (plants.isEmpty) {
            return const Center(
              child: Text(
                'No plants in this zone',
              ),
            );
          }

          return ListView.builder(
            itemCount: plants.length,
            itemBuilder: (context, index) {

              final plant =
                  plants[index];

              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.eco,
                    color: Colors.green,
                  ),
                  title: Text(
                    plant.name,
                  ),
                  subtitle: Text(
                    plant.species,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PlantDetailScreen(
                          plant: plant,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}