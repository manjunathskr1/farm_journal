import 'package:flutter/material.dart';

import 'add_expense_screen.dart';
import 'expense_history_screen.dart';
import 'zone_list_screen.dart';
import 'backup_screen.dart';
import 'archived_plants_screen.dart';
import 'reminders_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'More',
        ),
      ),
      body: ListView(
        children: [

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.currency_rupee,
              ),
              title: const Text(
                'Expenses',
              ),
              subtitle: const Text(
                'Add new expense',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const AddExpenseScreen(),
                  ),
                );
              },
            ),
          ),

Card(
  child: ListTile(
    leading: const Icon(
      Icons.notifications,
    ),
    title: const Text(
      'Reminders',
    ),
    subtitle: const Text(
      'View pending reminders',
    ),
    trailing: const Icon(
      Icons.arrow_forward_ios,
    ),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const RemindersScreen(),
        ),
      );
    },
  ),
),


          Card(
            child: ListTile(
              leading: const Icon(
                Icons.receipt_long,
              ),
              title: const Text(
                'Expense History',
              ),
              subtitle: const Text(
                'View all expenses',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const ExpenseHistoryScreen(),
                  ),
                );
              },
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.map,
              ),
              title: const Text(
                'Farm Map',
              ),
              subtitle: const Text(
                'Browse by zones',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const ZoneListScreen(),
                  ),
                );
              },
            ),
          ),

Card(
  child: ListTile(
    leading: const Icon(
      Icons.archive,
    ),
    title: const Text(
      'Archived Plants',
    ),
    subtitle: const Text(
      'Dead and removed plants',
    ),
    trailing: const Icon(
      Icons.arrow_forward_ios,
    ),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const ArchivedPlantsScreen(),
        ),
      );
    },
  ),
),



          Card(
            child: ListTile(
              leading: const Icon(
                Icons.backup,
              ),
              title: const Text(
                'Backup',
              ),
              subtitle: const Text(
                'Export farm data',
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const BackupScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}