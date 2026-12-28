import 'package:material_ui/material_ui.dart';

/// Switch whose thumb shows a sun in light mode and a moon in dark mode.
class ThemeToggle extends StatelessWidget {
  const ThemeToggle({super.key, required this.dark, required this.onChanged});

  final bool dark;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: dark ? 'Use light mode' : 'Use dark mode',
      child: Switch(
        value: dark,
        onChanged: onChanged,
        thumbIcon: WidgetStatePropertyAll(
          Icon(dark ? Icons.dark_mode : Icons.light_mode),
        ),
      ),
    );
  }
}
