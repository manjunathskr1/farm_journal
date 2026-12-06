import 'package:flutter/material.dart';

class DashboardStatCard
    extends StatelessWidget {

  final IconData icon;
  final String title;
  final String value;

  const DashboardStatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(
      BuildContext context) {

    return Card(
  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(16),
  ),
      child: ListTile(
        leading: Icon(icon),
        title: Text(
          '$title: $value',
        ),
      ),
    );
  }
}