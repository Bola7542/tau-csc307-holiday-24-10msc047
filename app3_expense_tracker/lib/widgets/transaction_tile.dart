import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';

/// One row in the list. Swipe left to delete.
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.onDismissed,
  });

  final Transaction transaction;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final isIncome = transaction.type == TransactionType.income;
    final amount = formatMoney(transaction.amountInKobo);

    return Dismissible(
      key: ValueKey(transaction.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      background: Container(
        color: colors.errorContainer,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: Icon(Icons.delete_outline, color: colors.onErrorContainer),
      ),
      child: ListTile(
        leading: CircleAvatar(child: Icon(transaction.category.icon)),
        title: Text(
          transaction.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${transaction.category.label}, ${formatDate(transaction.date)}',
        ),
        trailing: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 130),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              isIncome ? '+ $amount' : '- $amount',
              style: text.titleMedium?.copyWith(
                color: isIncome ? colors.primary : colors.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
