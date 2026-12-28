import 'package:material_ui/material_ui.dart';

import 'cgpa_page.dart';
import 'converter_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Campus Calculator'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Converter'),
              Tab(text: 'CGPA'),
            ],
          ),
        ),
        body: const SafeArea(
          child: TabBarView(children: [ConverterPage(), CgpaPage()]),
        ),
      ),
    );
  }
}
