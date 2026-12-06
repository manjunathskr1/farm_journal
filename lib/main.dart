import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const FarmJournalApp());
}

class FarmJournalApp extends StatelessWidget {
  const FarmJournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Farm Journal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: MainScreen(),
    );
  }
}