import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/expense.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() =>
      _AddExpenseScreenState();
}

class _AddExpenseScreenState
    extends State<AddExpenseScreen> {

  final _amountController =
      TextEditingController();

  final _notesController =
      TextEditingController();

  String _category = 'Fertilizer';

  DateTime _expenseDate =
      DateTime.now();

  final categories = [
    'Fertilizer',
    'Manure',
    'Seeds',
    'Saplings',
    'Irrigation',
    'Labour',
    'Infrastructure',
    'Tools',
    'Transport',
    'Other',
  ];

  Future<void> _pickDate() async {

    final picked =
        await showDatePicker(
      context: context,
      initialDate: _expenseDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() {
        _expenseDate = picked;
      });
    }
  }

  Future<void> _saveExpense() async {

    if (_amountController.text.isEmpty) {
      return;
    }

    final expense = Expense(
      category: _category,
      amount: double.parse(
        _amountController.text,
      ),
      notes: _notesController.text,
      expenseDate: _expenseDate,
    );

    await DatabaseHelper.instance
        .insertExpense(expense);

    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Add Expense',
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [

            DropdownButtonFormField<
                String>(
              value: _category,
              decoration:
                  const InputDecoration(
                labelText:
                    'Category',
                border:
                    OutlineInputBorder(),
              ),
              items: categories
                  .map(
                    (category) =>
                        DropdownMenuItem(
                      value: category,
                      child:
                          Text(category),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _category = value!;
                });
              },
            ),

            const SizedBox(height: 16),

            TextField(
              controller:
                  _amountController,
              keyboardType:
                  TextInputType.number,
              decoration:
                  const InputDecoration(
                labelText:
                    'Amount',
                border:
                    OutlineInputBorder(),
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
                    'Notes',
                border:
                    OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            ListTile(
              title:
                  const Text('Date'),
              subtitle: Text(
                _expenseDate
                    .toString()
                    .split(' ')[0],
              ),
              trailing: const Icon(
                Icons.calendar_month,
              ),
              onTap: _pickDate,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed:
                  _saveExpense,
              child: const Text(
                'Save Expense',
              ),
            ),
          ],
        ),
      ),
    );
  }
}