import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';

/// Type and category filters. A null value means "show all".
class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
    required this.type,
    required this.category,
    required this.onTypeChanged,
    required this.onCategoryChanged,
  });

  final TransactionType? type;
  final TransactionCategory? category;
  final ValueChanged<TransactionType?> onTypeChanged;
  final ValueChanged<TransactionCategory?> onCategoryChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<TransactionType?>(
          showSelectedIcon: false,
          segments: [
            const ButtonSegment(value: null, label: Text('All')),
            for (final type in TransactionType.values)
              ButtonSegment(value: type, label: Text(type.label)),
          ],
          selected: {type},
          onSelectionChanged: (selection) => onTypeChanged(selection.first),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final option in TransactionCategory.forType(type))
              FilterChip(
                label: Text(option.label),
                selected: category == option,
                onSelected: (selected) =>
                    onCategoryChanged(selected ? option : null),
              ),
          ],
        ),
      ],
    );
  }
}
