import 'package:material_ui/material_ui.dart';

import '../models/gradebook.dart';

class CgpaHeader extends StatelessWidget {
  const CgpaHeader({super.key, required this.courses});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        SizedBox.square(
          dimension: 112,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Inset by half the stroke, which is drawn outside the box.
              Padding(
                padding: const EdgeInsets.all(5),
                child: CircularProgressIndicator(
                  value: courses.cgpa / 5,
                  strokeWidth: 10,
                  backgroundColor: colors.surfaceContainerHighest,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: FittedBox(
                  child: Text(
                    courses.cgpa.toStringAsFixed(2),
                    style: text.headlineMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                courses.isEmpty ? 'No courses yet' : courses.degreeClass,
                style: text.titleLarge,
              ),
              const SizedBox(height: 4),
              Text('${courses.totalPoints} points'),
              Text('${courses.totalUnits} units'),
            ],
          ),
        ),
      ],
    );
  }
}
