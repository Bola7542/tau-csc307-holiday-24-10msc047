import 'transaction.dart';

/// Totals for a set of transactions.
class TransactionSummary {
  const TransactionSummary({required this.income, required this.expenses});

  factory TransactionSummary.of(Iterable<Transaction> transactions) {
    var income = 0;
    var expenses = 0;
    for (final transaction in transactions) {
      switch (transaction.type) {
        case TransactionType.income:
          income += transaction.amountInKobo;
        case TransactionType.expense:
          expenses += transaction.amountInKobo;
      }
    }
    return TransactionSummary(income: income, expenses: expenses);
  }

  final int income;
  final int expenses;

  int get balance => income - expenses;

  /// Share of income already spent, from 0 to 1. Null when there is no income.
  double? get spentFraction =>
      income == 0 ? null : (expenses / income).clamp(0, 1).toDouble();
}

/// Applies the active filters and sorts newest first.
List<Transaction> filterTransactions(
  Iterable<Transaction> transactions, {
  TransactionType? type,
  TransactionCategory? category,
}) {
  return transactions
      .where((t) => type == null || t.type == type)
      .where((t) => category == null || t.category == category)
      .toList()
    ..sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : b.id.compareTo(a.id);
    });
}
