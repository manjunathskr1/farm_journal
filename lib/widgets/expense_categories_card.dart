import 'package:flutter/material.dart';

class ExpenseCategoriesCard
    extends StatelessWidget {

  final Future<
      List<Map<String, dynamic>>>
      expenseCategories;

  const ExpenseCategoriesCard({
    super.key,
    required this.expenseCategories,
  });

  @override
  Widget build(
      BuildContext context) {

    return FutureBuilder<
        List<Map<String, dynamic>>>(
      future: expenseCategories,

      builder:
          (context, snapshot) {

        if (!snapshot.hasData) {
          return const SizedBox();
        }

        final categories =
            snapshot.data!;

        if (categories.isEmpty) {
          return const SizedBox();
        }

        return Card(
  shape:
      RoundedRectangleBorder(
    borderRadius:
        BorderRadius.circular(16),
  ),
          child: Padding(
            padding:
                const EdgeInsets.all(
                    12),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [

                const Text(
                  'Expense Categories',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight
                            .bold,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                ...categories.map(
                  (category) {

                    return Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        vertical: 2,
                      ),

                      child: Text(
                        '${category['category']}: ₹${(category['total'] as num).toStringAsFixed(0)}',
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}