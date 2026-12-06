import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../database/database_helper.dart';
import '../models/photo.dart';

class AddPhotoScreen extends StatefulWidget {
  final int plantId;

  const AddPhotoScreen({
    super.key,
    required this.plantId,
  });

  @override
  State<AddPhotoScreen> createState() =>
      _AddPhotoScreenState();
}

class _AddPhotoScreenState
    extends State<AddPhotoScreen> {

  File? _image;

  final TextEditingController
      _notesController =
      TextEditingController();

  Future<void> _pickImage() async {

    final picker = ImagePicker();

    final pickedFile =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> _savePhoto() async {

    if (_image == null) {
      return;
    }

    final photo = PlantPhoto(
      plantId: widget.plantId,
      photoPath: _image!.path,
      photoDate: DateTime.now(),
      notes: _notesController.text,
    );

    await DatabaseHelper.instance
        .insertPhoto(photo);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Photo',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            ElevatedButton(
              onPressed: _pickImage,
              child: const Text(
                'Choose Photo',
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller:
                  _notesController,
              maxLines: 3,
              decoration:
                  const InputDecoration(
                labelText:
                    'Photo Notes',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            if (_image != null)
              Expanded(
                child: Image.file(
                  _image!,
                ),
              ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: _savePhoto,
              child: const Text(
                'Save Photo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}