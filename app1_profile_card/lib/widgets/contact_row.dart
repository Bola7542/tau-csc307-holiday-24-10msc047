import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/profile.dart';

/// Icon, label and value with a button that copies the value.
class ContactRow extends StatelessWidget {
  const ContactRow({super.key, required this.contact});

  final Contact contact;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: contact.value));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text('${contact.label} copied to clipboard')),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(contact.icon, color: colors.onSecondaryContainer),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.label,
                  style: text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                Text(contact.value, style: text.bodyLarge),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Copy ${contact.label.toLowerCase()}',
            onPressed: () => _copy(context),
            icon: const Icon(Icons.content_copy, size: 20),
          ),
        ],
      ),
    );
  }
}
