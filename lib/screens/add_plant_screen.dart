import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/plant.dart';
import '../data/zones.dart';

class AddPlantScreen extends StatefulWidget {
  const AddPlantScreen({super.key});

  @override
  State<AddPlantScreen> createState() =>
      _AddPlantScreenState();
}

class _AddPlantScreenState
    extends State<AddPlantScreen> {

  final _nameController =
      TextEditingController();

  String _selectedZone =
      farmZones.first;

  DateTime _selectedDate =
      DateTime.now();

  Future<void> _pickDate() async {

    final picked =
        await showDatePicker(
      context: context,
      initialDate:
          _selectedDate,
      firstDate:
          DateTime(2000),
      lastDate:
          DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDate =
            picked;
      });
    }
  }

  Future<void> _savePlant() async {

    if (_nameController
        .text
        .isEmpty) {
      return;
    }

    final plant = Plant(
      name:
          _nameController.text,
      species:
          _nameController.text,
      zone:
          _selectedZone,
      plantedDate:
          _selectedDate,
      status: 'Active',
    );

 await DatabaseHelper.instance.insertPlant(
  plant,
);

if (!mounted) {
  return;
}

ScaffoldMessenger.of(context)
    .showSnackBar(
  const SnackBar(
    content: Text(
      '✅ Plant saved',
    ),
    duration:
        Duration(seconds: 2),
  ),
);

Navigator.pop(context);
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Plant',
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets
                .all(16),
        child: Column(
          children: [

            TextField(
              controller:
                  _nameController,
              autofocus: true,
              decoration:
                  const InputDecoration(
                labelText:
                    'Plant Name',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(
              height: 16,
            ),

            DropdownButtonFormField<
                String>(
              value:
                  _selectedZone,
              decoration:
                  const InputDecoration(
                labelText:
                    'Zone',
                border:
                    OutlineInputBorder(),
              ),
              items:
                  farmZones
                      .map(
                        (zone) =>
                            DropdownMenuItem(
                          value:
                              zone,
                          child:
                              Text(
                            zone,
                          ),
                        ),
                      )
                      .toList(),
              onChanged:
                  (value) {
                setState(() {
                  _selectedZone =
                      value!;
                });
              },
            ),

            const SizedBox(
              height: 16,
            ),

            ListTile(
              title:
                  const Text(
                'Planting Date',
              ),
              subtitle: Text(
                _selectedDate
                    .toString()
                    .split(
                        ' ')[0],
              ),
              trailing:
                  const Icon(
                Icons
                    .calendar_month,
              ),
              onTap:
                  _pickDate,
            ),

            const SizedBox(
              height: 20,
            ),

            ElevatedButton(
              onPressed:
                  _savePlant,
              child:
                  const Text(
                'Save Plant',
              ),
            ),
          ],
        ),
      ),
    );
  }
}