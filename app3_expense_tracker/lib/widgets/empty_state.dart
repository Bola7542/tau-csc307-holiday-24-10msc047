import 'package:material_ui/material_ui.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.hasTransactions});

  /// True when transactions exist but the filters hide all of them.
  final bool hasTransactions;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      child: Column(
        children: [
          Icon(
            hasTransactions ? Icons.filter_list_off : Icons.receipt_long,
            size: 48,
            color: colors.outline,
          ),
          const SizedBox(height: 16),
          Text(
            hasTransactions ? 'Nothing matches' : 'No transactions yet',
            style: text.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            hasTransactions
                ? 'Try a different type or category.'
                : 'Add your first income or expense to get started.',
            textAlign: TextAlign.center,
            style: text.bodyMedium,
          ),
        ],
      ),
    );
  }
}
