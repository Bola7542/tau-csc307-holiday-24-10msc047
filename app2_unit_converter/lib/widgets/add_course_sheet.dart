import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/gradebook.dart';

/// Bottom sheet form that closes with the new [Course].
class AddCourseSheet extends StatefulWidget {
  const AddCourseSheet({super.key});

  @override
  State<AddCourseSheet> createState() => _AddCourseSheetState();
}

class _AddCourseSheetState extends State<AddCourseSheet> {
  static const _maxUnits = 12;

  final _form = GlobalKey<FormState>();
  final _code = TextEditingController();
  final _units = TextEditingController();
  Grade _grade = Grade.a;

  @override
  void dispose() {
    _code.dispose();
    _units.dispose();
    super.dispose();
  }

  String? _checkCode(String? code) =>
      (code ?? '').trim().isEmpty ? 'Enter the course code' : null;

  String? _checkUnits(String? input) {
    final units = int.tryParse((input ?? '').trim());
    if (units == null) return 'Enter a whole number of units';
    if (units < 1 || units > _maxUnits) return 'Use 1 to $_maxUnits units';
    return null;
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    Navigator.pop(
      context,
      Course(
        code: _code.text.trim().toUpperCase(),
        units: int.parse(_units.text.trim()),
        grade: _grade,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // The bottom inset lifts the form above the on-screen keyboard.
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _form,
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('New course', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _code,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              inputFormatters: [LengthLimitingTextInputFormatter(20)],
              decoration: const InputDecoration(
                labelText: 'Course code',
                hintText: 'CSC 307',
              ),
              validator: _checkCode,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _units,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Credit units'),
              validator: _checkUnits,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: 16),
            const Text('Grade'),
            const SizedBox(height: 8),
            SegmentedButton<Grade>(
              showSelectedIcon: false,
              segments: [
                for (final grade in Grade.values)
                  ButtonSegment(value: grade, label: Text(grade.letter)),
              ],
              selected: {_grade},
              onSelectionChanged: (picked) =>
                  setState(() => _grade = picked.single),
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _submit, child: const Text('Save course')),
          ],
        ),
      ),
    );
  }
}
