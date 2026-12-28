import 'package:app3_expense_tracker/models/transaction.dart';
import 'package:app3_expense_tracker/models/transaction_summary.dart';
import 'package:app3_expense_tracker/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

Transaction tx(int id, int kobo, TransactionCategory category, int day) =>
    Transaction(
      id: id,
      title: 'Item $id',
      amountInKobo: kobo,
      type: category.types.first,
      category: category,
      date: DateTime(2026, 12, day),
    );

void main() {
  final transactions = [
    tx(1, 1000000, TransactionCategory.allowance, 1),
    tx(2, 150050, TransactionCategory.food, 3),
    tx(3, 50000, TransactionCategory.transport, 2),
  ];

  test('summary adds up income, expenses and balance', () {
    final summary = TransactionSummary.of(transactions);
    expect(summary.income, 1000000);
    expect(summary.expenses, 200050);
    expect(summary.balance, 799950);
    expect(TransactionSummary.of([]).spentFraction, isNull);
  });

  test('filters combine and results are newest first', () {
    List<int> ids(List<Transaction> list) => [for (final t in list) t.id];

    expect(ids(filterTransactions(transactions)), [2, 3, 1]);
    expect(
      ids(filterTransactions(transactions, type: TransactionType.expense)),
      [2, 3],
    );
    expect(
      ids(filterTransactions(transactions, category: TransactionCategory.food)),
      [2],
    );
  });

  test('amount parsing and validation', () {
    expect(parseNaira('1,500.50'), 150050);
    expect(parseNaira('0.29'), 29);
    for (final bad in ['', 'abc', '-5', '0', '1.234', 'NaN', '99999999999']) {
      expect(validateAmount(bad), isNotNull, reason: 'input: $bad');
    }
    expect(validateAmount('1500'), isNull);
  });
}
