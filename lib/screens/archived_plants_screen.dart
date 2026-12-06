import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/plant.dart';
import 'plant_detail_screen.dart';

class ArchivedPlantsScreen
    extends StatefulWidget {

  const ArchivedPlantsScreen({
    super.key,
  });

  @override
  State<ArchivedPlantsScreen>
      createState() =>
          _ArchivedPlantsScreenState();
}

class _ArchivedPlantsScreenState
    extends State<ArchivedPlantsScreen> {

  late Future<List<Plant>>
      _plants;

  @override
  void initState() {
    super.initState();

    _plants =
        DatabaseHelper.instance
            .getArchivedPlants();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Archived Plants',
        ),
      ),

      body: FutureBuilder<
          List<Plant>>(
        future: _plants,

        builder:
            (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          final plants =
              snapshot.data!;

          if (plants.isEmpty) {
            return const Center(
              child: Text(
                'No archived plants',
              ),
            );
          }

          return ListView.builder(
            itemCount:
                plants.length,

            itemBuilder:
                (context, index) {

              final plant =
                  plants[index];

              return Card(
                child: ListTile(
                  title:
                      Text(
                    plant.name,
                  ),

                  subtitle:
                      Text(
                    plant.status,
                  ),

                  onTap: () async {

  await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          PlantDetailScreen(
        plant: plant,
      ),
    ),
  );

  setState(() {

    _plants =
        DatabaseHelper.instance
            .getArchivedPlants();

  });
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