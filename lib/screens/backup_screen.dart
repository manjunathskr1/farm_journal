import 'package:flutter/material.dart';

import '../services/backup_service.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() =>
      _BackupScreenState();
}

class _BackupScreenState
    extends State<BackupScreen> {

  String _message = '';

  Future<void> _export() async {

    final path =
        await BackupService.exportData();

    setState(() {
      _message =
          'Backup saved:\n$path';
    });
  }

  Future<void> _import() async {

  await BackupService.importData();

  setState(() {
    _message =
        'Backup restored successfully';
  });
}

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Backup'),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [

            ElevatedButton(
              onPressed: _export,
              child: const Text(
                'Export Backup',
              ),
            ),

            const SizedBox(height: 12),

ElevatedButton(
  onPressed: _import,
  child: const Text(
    'Import Backup',
  ),
),

            const SizedBox(height: 20),

            Text(_message),
          ],
        ),
      ),
    );
  }
}