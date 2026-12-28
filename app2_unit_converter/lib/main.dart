import 'package:material_ui/material_ui.dart';

import 'screens/home_page.dart';

void main() => runApp(const StudentToolsApp());

class StudentToolsApp extends StatelessWidget {
  const StudentToolsApp({super.key});

  ThemeData _themeFor(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF8A3324),
      brightness: brightness,
    ),
    inputDecorationTheme: const InputDecorationTheme(filled: true),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Tools',
      debugShowCheckedModeBanner: false,
      theme: _themeFor(Brightness.light),
      darkTheme: _themeFor(Brightness.dark),
      home: const HomePage(),
    );
  }
}
