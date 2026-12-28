import 'package:material_ui/material_ui.dart';

import 'data/profile.dart';
import 'screens/profile_page.dart';

void main() => runApp(const DigitalIdApp());

class DigitalIdApp extends StatefulWidget {
  const DigitalIdApp({super.key});

  @override
  State<DigitalIdApp> createState() => _DigitalIdAppState();
}

class _DigitalIdAppState extends State<DigitalIdApp> {
  bool _dark = false;

  ThemeData _themeFor(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1F4E9E),
      brightness: brightness,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Digital ID',
      debugShowCheckedModeBanner: false,
      theme: _themeFor(_dark ? Brightness.dark : Brightness.light),
      home: ProfilePage(
        profile: myProfile,
        dark: _dark,
        onThemeChanged: (dark) => setState(() => _dark = dark),
      ),
    );
  }
}
