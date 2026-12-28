import 'package:material_ui/material_ui.dart';

import '../models/transaction.dart';
import '../utils/formatters.dart';
import '../utils/validators.dart';

/// Form screen that pops with the new [Transaction], or null if cancelled.
class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  TransactionType _type = TransactionType.expense;
  TransactionCategory _category = TransactionCategory.food;
  DateTime _date = DateUtils.dateOnly(DateTime.now());

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _setType(TransactionType type) {
    setState(() {
      _type = type;
      final categories = TransactionCategory.forType(type);
      if (!categories.contains(_category)) _category = categories.first;
    });
  }

  Future<void> _pickDate() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(today.year - 5),
      lastDate: today,
    );
    if (picked == null || !mounted) return;
    setState(() => _date = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pop(
      context,
      Transaction(
        id: DateTime.now().microsecondsSinceEpoch,
        title: _titleController.text.trim(),
        amountInKobo: parseNaira(_amountController.text)!,
        type: _type,
        category: _category,
        date: _date,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add transaction')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteractionIfError,
                child: _buildFields(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFields() {
    const gap = SizedBox(height: 16);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<TransactionType>(
          segments: [
            for (final type in TransactionType.values)
              ButtonSegment(value: type, label: Text(type.label)),
          ],
          selected: {_type},
          onSelectionChanged: (selection) => _setType(selection.first),
        ),
        const SizedBox(height: 24),
        TextFormField(
          controller: _titleController,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          maxLength: 60,
          decoration: const InputDecoration(labelText: 'Title'),
          validator: validateTitle,
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Amount',
            prefixText: '₦ ',
          ),
          validator: validateAmount,
        ),
        gap,
        DropdownButtonFormField<TransactionCategory>(
          // A new key per type rebuilds the field with that type's categories.
          key: ValueKey(_type),
          initialValue: _category,
          isExpanded: true,
          decoration: const InputDecoration(labelText: 'Category'),
          items: [
            for (final category in TransactionCategory.forType(_type))
              DropdownMenuItem(value: category, child: Text(category.label)),
          ],
          onChanged: (category) => _category = category ?? _category,
        ),
        gap,
        InkWell(
          onTap: _pickDate,
          borderRadius: BorderRadius.circular(4),
          child: InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Date',
              suffixIcon: Icon(Icons.calendar_today),
            ),
            child: Text(formatDate(_date)),
          ),
        ),
        const SizedBox(height: 24),
        FilledButton(onPressed: _save, child: const Text('Save transaction')),
      ],
    );
  }
}
