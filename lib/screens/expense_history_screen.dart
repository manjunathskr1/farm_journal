import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/expense.dart';

class ExpenseHistoryScreen extends StatefulWidget {
  const ExpenseHistoryScreen({
    super.key,
  });

  @override
  State<ExpenseHistoryScreen> createState() =>
      _ExpenseHistoryScreenState();
}

class _ExpenseHistoryScreenState
    extends State<ExpenseHistoryScreen> {

  late Future<List<Expense>> _expenses;

  late Future<List<Map<String, dynamic>>>
      _categoryTotals;

  @override
  void initState() {
    super.initState();

    _expenses =
        DatabaseHelper.instance.getExpenses();

    _categoryTotals =
        DatabaseHelper.instance
            .getExpenseTotalsByCategory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Expense History',
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            FutureBuilder<
                List<Map<String, dynamic>>>(
              future: _categoryTotals,
              builder: (
                context,
                snapshot,
              ) {

                if (!snapshot.hasData) {
                  return const SizedBox();
                }

                final categories =
                    snapshot.data!;

                return Card(
                  margin:
                      const EdgeInsets.all(
                    12,
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.all(
                      12,
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [

                        const Text(
                          'Category Summary',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        ...categories.map(
                          (category) {

                            return Padding(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                vertical: 4,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                children: [

                                  Text(
                                    category[
                                        'category'],
                                  ),

                                  Text(
                                    '₹${(category['total'] as num).toStringAsFixed(0)}',
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            FutureBuilder<List<Expense>>(
              future: _expenses,
              builder: (
                context,
                snapshot,
              ) {

                if (!snapshot.hasData) {
                  return const Center(
                    child:
                        CircularProgressIndicator(),
                  );
                }

                final expenses =
                    snapshot.data!;

                if (expenses.isEmpty) {
                  return const Padding(
                    padding:
                        EdgeInsets.all(20),
                    child: Text(
                      'No expenses yet',
                    ),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  itemCount:
                      expenses.length,
                  itemBuilder:
                      (context, index) {

                    final expense =
                        expenses[index];

                    return Card(
                      margin:
                          const EdgeInsets.all(
                        8,
                      ),
                      child: ListTile(
                        leading:
                            const Icon(
                          Icons
                              .currency_rupee,
                        ),
                        title: Text(
                          expense.category,
                        ),
                        subtitle: Text(
                          expense.expenseDate
                              .toString()
                              .split(' ')[0],
                        ),
                        trailing: Text(
                          '₹${expense.amount.toStringAsFixed(0)}',
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}