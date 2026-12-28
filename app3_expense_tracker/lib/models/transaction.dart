import 'package:material_ui/material_ui.dart';

enum TransactionType {
  income('Income'),
  expense('Expense');

  const TransactionType(this.label);

  final String label;
}

enum TransactionCategory {
  food('Food', Icons.restaurant, {TransactionType.expense}),
  transport('Transport', Icons.directions_bus, {TransactionType.expense}),
  data('Data', Icons.wifi, {TransactionType.expense}),
  allowance('Allowance', Icons.account_balance_wallet, {
    TransactionType.income,
  }),
  gift('Gift', Icons.card_giftcard, {TransactionType.income}),
  other('Other', Icons.category, {
    TransactionType.income,
    TransactionType.expense,
  });

  const TransactionCategory(this.label, this.icon, this.types);

  final String label;
  final IconData icon;

  /// The transaction types this category can be used with.
  final Set<TransactionType> types;

  static List<TransactionCategory> forType(TransactionType? type) => [
    for (final category in values)
      if (type == null || category.types.contains(type)) category,
  ];
}

class Transaction {
  const Transaction({
    required this.id,
    required this.title,
    required this.amountInKobo,
    required this.type,
    required this.category,
    required this.date,
  });

  final int id;
  final String title;

  /// Money is stored as whole kobo (1/100 naira) so that adding many amounts
  /// never picks up floating-point rounding errors.
  final int amountInKobo;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
}
