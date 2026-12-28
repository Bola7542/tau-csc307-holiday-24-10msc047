import 'package:material_ui/material_ui.dart';

import '../models/transaction_summary.dart';
import '../utils/formatters.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.summary});

  final TransactionSummary summary;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = colors.onPrimaryContainer;
    final spent = summary.spentFraction;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Remaining balance',
            style: text.bodyMedium?.copyWith(color: onCard),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formatMoney(summary.balance),
              style: text.headlineLarge?.copyWith(
                color: summary.balance < 0 ? colors.error : onCard,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _Total(
                  icon: Icons.arrow_downward,
                  label: 'Income',
                  amount: summary.income,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _Total(
                  icon: Icons.arrow_upward,
                  label: 'Expenses',
                  amount: summary.expenses,
                ),
              ),
            ],
          ),
          if (spent != null) ...[
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: spent,
              color: summary.balance < 0 ? colors.error : colors.primary,
              backgroundColor: colors.surface,
              borderRadius: BorderRadius.circular(4),
              minHeight: 8,
            ),
            const SizedBox(height: 8),
            Text(
              summary.balance < 0
                  ? 'You have spent more than your income'
                  : '${(spent * 100).round()}% of income spent',
              style: text.bodySmall?.copyWith(color: onCard),
            ),
          ],
        ],
      ),
    );
  }
}

class _Total extends StatelessWidget {
  const _Total({required this.icon, required this.label, required this.amount});

  final IconData icon;
  final String label;
  final int amount;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onPrimaryContainer;
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: text.bodyMedium?.copyWith(color: color),
              ),
            ),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            formatMoney(amount),
            style: text.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
