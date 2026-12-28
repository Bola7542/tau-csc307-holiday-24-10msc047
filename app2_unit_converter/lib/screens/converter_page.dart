import 'package:material_ui/material_ui.dart';

import '../models/measure.dart';
import '../widgets/page_list.dart';

/// Converts one amount into every other unit of the measure as you type.
class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage>
    with AutomaticKeepAliveClientMixin {
  final _amount = TextEditingController(text: '1');
  Measure _measure = Measure.length;
  Unit _from = Measure.length.units.first;

  // Keeps the typed amount when the user visits the other tab.
  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _selectMeasure(Measure measure) {
    setState(() {
      _measure = measure;
      _from = measure.units.first;
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final error = _measure.validate(_amount.text, _from);

    return PageList(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final measure in Measure.values)
              ChoiceChip(
                label: Text(measure.label),
                selected: measure == _measure,
                onSelected: (_) => _selectMeasure(measure),
              ),
          ],
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _amount,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: InputDecoration(
            labelText: 'Amount',
            errorText: error,
            errorMaxLines: 2,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<Unit>(
          // A new key resets the field when the list of units changes.
          key: ValueKey(_measure),
          initialValue: _from,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'From'),
          items: [
            for (final unit in _measure.units)
              DropdownMenuItem(
                value: unit,
                child: Text('${unit.name} (${unit.symbol})'),
              ),
          ],
          onChanged: (unit) => setState(() => _from = unit ?? _from),
        ),
        const SizedBox(height: 24),
        for (final unit in _measure.units)
          if (unit != _from)
            _ResultRow(
              unit: unit,
              result: error == null
                  ? formatAmount(
                      convert(
                        double.parse(_amount.text.trim()),
                        from: _from,
                        to: unit,
                      ),
                    )
                  : '-',
            ),
      ],
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.unit, required this.result});

  final Unit unit;
  final String result;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            Expanded(child: Text(unit.name, style: text.bodyLarge)),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: Text(
                '$result ${unit.symbol}',
                textAlign: TextAlign.end,
                style: text.titleLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
