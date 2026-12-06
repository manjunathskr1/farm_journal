import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/plant.dart';

class EditPlantScreen extends StatefulWidget {
  final Plant plant;

  const EditPlantScreen({
    super.key,
    required this.plant,
  });

  @override
  State<EditPlantScreen> createState() =>
      _EditPlantScreenState();
}

class _EditPlantScreenState
    extends State<EditPlantScreen> {

  late TextEditingController
      _nameController;



  late TextEditingController
      _zoneController;

  late DateTime _plantedDate;
  String _status = 'Active';

  @override
  void initState() {
    super.initState();

    
    

    _nameController =
        TextEditingController(
      text: widget.plant.name,
    );

  

    _zoneController =
        TextEditingController(
      text: widget.plant.zone,
    );

    _plantedDate =
        widget.plant.plantedDate;
        _status = widget.plant.status;

  }

  Future<void> _pickDate() async {

    final picked =
        await showDatePicker(
      context: context,
      initialDate: _plantedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _plantedDate = picked;
      });
    }
  }

  Future<void> _savePlant() async {

   final updatedPlant = Plant(
  id: widget.plant.id,
  name: _nameController.text,
  species: _nameController.text,
  zone: _zoneController.text,
  plantedDate: _plantedDate,
  status: _status,
);

    await DatabaseHelper.instance
        .updatePlant(updatedPlant);

    if (context.mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _zoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Plant',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller:
                  _nameController,
              decoration:
                  const InputDecoration(
                labelText:
                    'Plant Name',
              ),
            ),

            const SizedBox(height: 12),

            

            const SizedBox(height: 12),

            TextField(
  controller:
      _zoneController,
  decoration:
      const InputDecoration(
    labelText:
        'Zone',
  ),
),

const SizedBox(height: 12),

DropdownButtonFormField<String>(
  value: _status,
  decoration:
      const InputDecoration(
    labelText: 'Status',
  ),
  items: const [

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
      _status = value!;
    });
  },
),

const SizedBox(height: 12),

            ListTile(
              title: const Text(
                'Planted Date',
              ),
              subtitle: Text(
                _plantedDate
                    .toString()
                    .split(' ')[0],
              ),
              trailing:
                  const Icon(
                Icons.calendar_month,
              ),
              onTap: _pickDate,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _savePlant,
              child: const Text(
                'Save Changes',
              ),
            ),
          ],
        ),
      ),
    );
  }
}