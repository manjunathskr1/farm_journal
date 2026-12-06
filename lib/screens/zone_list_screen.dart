import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import 'zone_plants_screen.dart';

class ZoneListScreen extends StatelessWidget {
  const ZoneListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Zones'),
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: DatabaseHelper.instance.getZoneCounts(),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final zones = snapshot.data!;

          return ListView.builder(
            itemCount: zones.length,
            itemBuilder: (context, index) {

              final zone = zones[index];

              return Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.map,
                  ),
                  title: Text(
                    zone['zone'],
                  ),
                  subtitle: Text(
                    '${zone['count']} plants',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ZonePlantsScreen(
                          zoneName:
                              zone['zone'],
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