import 'package:material_ui/material_ui.dart';

import '../models/gradebook.dart';
import '../widgets/add_course_sheet.dart';
import '../widgets/cgpa_header.dart';
import '../widgets/page_list.dart';

class CgpaPage extends StatefulWidget {
  const CgpaPage({super.key});

  @override
  State<CgpaPage> createState() => _CgpaPageState();
}

class _CgpaPageState extends State<CgpaPage>
    with AutomaticKeepAliveClientMixin {
  final List<Course> _courses = [];

  // Keeps the courses when the user visits the other tab.
  @override
  bool get wantKeepAlive => true;

  Future<void> _addCourse() async {
    final course = await showModalBottomSheet<Course>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const AddCourseSheet(),
    );
    if (course != null && mounted) setState(() => _courses.add(course));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return PageList(
      children: [
        CgpaHeader(courses: _courses),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _addCourse,
          icon: const Icon(Icons.add),
          label: const Text('Add course'),
        ),
        const SizedBox(height: 16),
        if (_courses.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Add your courses to see your CGPA.',
              textAlign: TextAlign.center,
            ),
          ),
        for (final course in _courses)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(child: Text(course.grade.letter)),
            title: Text(course.code),
            subtitle: Text(
              '${course.units} ${course.units == 1 ? 'unit' : 'units'}, '
              '${course.qualityPoints} points',
            ),
            trailing: IconButton(
              tooltip: 'Remove ${course.code}',
              onPressed: () => setState(() => _courses.remove(course)),
              icon: const Icon(Icons.close),
            ),
          ),
      ],
    );
  }
}
