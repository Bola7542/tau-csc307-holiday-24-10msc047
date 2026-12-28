enum Grade {
  a(5),
  b(4),
  c(3),
  d(2),
  e(1),
  f(0);

  const Grade(this.points);

  final int points;

  String get letter => name.toUpperCase();
}

class Course {
  const Course({required this.code, required this.units, required this.grade});

  final String code;
  final int units;
  final Grade grade;

  int get qualityPoints => units * grade.points;
}

/// Calculations over a list of courses on the 5-point scale.
extension Gradebook on List<Course> {
  int get totalUnits => fold(0, (sum, course) => sum + course.units);

  int get totalPoints => fold(0, (sum, course) => sum + course.qualityPoints);

  /// Total quality points divided by total units; 0 when there are none.
  double get cgpa => totalUnits == 0 ? 0 : totalPoints / totalUnits;

  /// Common Nigerian 5-point class boundaries.
  String get degreeClass => switch ((cgpa * 100).round()) {
    >= 450 => 'First Class',
    >= 350 => 'Second Class Upper',
    >= 240 => 'Second Class Lower',
    >= 150 => 'Third Class',
    >= 100 => 'Pass',
    _ => 'Below pass',
  };
}
