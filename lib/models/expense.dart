class Expense {
  final int? id;
  final int? plantId;
  final String category;
  final double amount;
  final String notes;
  final DateTime expenseDate;

  Expense({
    this.id,
    this.plantId,
    required this.category,
    required this.amount,
    required this.notes,
    required this.expenseDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'plantId': plantId,
      'category': category,
      'amount': amount,
      'notes': notes,
      'expenseDate':
          expenseDate.toIso8601String(),
    };
  }

  factory Expense.fromMap(
      Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      plantId: map['plantId'],
      category: map['category'],
      amount: map['amount'],
      notes: map['notes'],
      expenseDate:
          DateTime.parse(map['expenseDate']),
    );
  }
}