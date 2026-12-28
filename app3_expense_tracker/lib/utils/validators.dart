/// Largest amount accepted: one billion naira.
const _maxNaira = 1000000000;

String? validateTitle(String? input) =>
    (input ?? '').trim().isEmpty ? 'Enter a title' : null;

String? validateAmount(String? input) {
  final text = (input ?? '').trim();
  if (text.isEmpty) return 'Enter an amount';
  final amount = parseNaira(text);
  if (amount == null) return 'Enter a number, e.g. 1500 or 1500.50';
  if (amount <= 0) return 'Amount must be more than zero';
  if (amount > _maxNaira * 100) return 'That amount is too large';
  return null;
}

/// Converts text such as "1,500.50" to kobo, or null if it is not an amount.
int? parseNaira(String input) {
  final text = input.trim().replaceAll(',', '');
  if (!RegExp(r'^-?\d{1,12}(\.\d{1,2})?$').hasMatch(text)) return null;
  return (double.parse(text) * 100).round();
}
