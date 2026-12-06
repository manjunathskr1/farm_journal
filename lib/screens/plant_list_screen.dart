import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/plant.dart';
import 'plant_detail_screen.dart';
import 'add_plant_screen.dart';

class PlantListScreen extends StatefulWidget {
  const PlantListScreen({super.key});

  @override
  State<PlantListScreen> createState() =>
      _PlantListScreenState();
}

class _PlantListScreenState
    extends State<PlantListScreen> {

  late Future<List<Plant>> _plants;

  String _searchText = '';
  String _statusFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadPlants();
  }

  void _loadPlants() {
    _plants =
    DatabaseHelper.instance
        .getActivePlants();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plants'),
      ),
      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search Plants',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchText =
                      value.toLowerCase();
                });
              },
            ),
          ),

          Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 8,
  ),
  child: DropdownButtonFormField<String>(
    value: _statusFilter,
    decoration: const InputDecoration(
      labelText: 'Filter Status',
      border: OutlineInputBorder(),
    ),
    items: const [

      DropdownMenuItem(
        value: 'All',
        child: Text('All'),
      ),

      DropdownMenuItem(
        value: 'Active',
        child: Text('Active'),
      ),

      DropdownMenuItem(
        value: 'Damaged',
        child: Text('Damaged'),
      ),

      DropdownMenuItem(
        value: 'Dead',
        child: Text('Dead'),
      ),

      DropdownMenuItem(
        value: 'Removed',
        child: Text('Removed'),
      ),
    ],
    onChanged: (value) {
      setState(() {
        _statusFilter = value!;
      });
    },
  ),
),
const SizedBox(height: 8),

          Expanded(
            child: FutureBuilder<List<Plant>>(
              future: _plants,
              builder: (context, snapshot) {

                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                if (!snapshot.hasData ||
                    snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      'No plants added yet',
                    ),
                  );
                }

                final data = snapshot.data!;

                final filteredPlants =
    data.where((plant) {

  final matchesSearch =

      plant.name
          .toLowerCase()
          .contains(_searchText) ||

      plant.zone
          .toLowerCase()
          .contains(_searchText);

  final matchesStatus =

      _statusFilter == 'All' ||

      plant.status ==
          _statusFilter;

  return matchesSearch &&
      matchesStatus;

}).toList();

                return ListView.builder(
                  itemCount:
                      filteredPlants.length,
                  itemBuilder:
                      (context, index) {

                    final plant =
                        filteredPlants[index];

                    return Card(
                      margin:
                          const EdgeInsets.all(
                              8),
                      child: ListTile(
                        leading: Icon(
  Icons.eco,
  color: plant.status == 'Active'
      ? Colors.green
      : plant.status == 'Damaged'
          ? Colors.orange
          : plant.status == 'Dead'
              ? Colors.red
              : Colors.grey,
),
                        title:
                            Text(plant.name),
                        subtitle: Text(
  '${plant.zone} • '
  '${plant.status == "Active"
      ? "🟢 Active"
      : plant.status == "Damaged"
          ? "🟠 Damaged"
          : plant.status == "Dead"
              ? "🔴 Dead"
              : "⚫ Removed"}',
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
    _loadPlants();
  });
},
                      ),
                    );
                  },
                );
              },
            ),
          ),

                ],
      ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: () async {

          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const AddPlantScreen(),
            ),
          );

          setState(() {
            _loadPlants();
          });
        },
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}