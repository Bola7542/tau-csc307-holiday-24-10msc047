import 'package:app2_unit_converter/models/gradebook.dart';
import 'package:flutter_test/flutter_test.dart';

Course course(int units, Grade grade) =>
    Course(code: 'CSC 307', units: units, grade: grade);

void main() {
  test('weights each grade by its units', () {
    final courses = [course(3, Grade.a), course(2, Grade.c)];
    expect(courses.totalUnits, 5);
    expect(courses.totalPoints, 21);
    expect(courses.cgpa, closeTo(4.2, 1e-9));
  });

  test('an empty list has a CGPA of 0', () {
    expect(<Course>[].cgpa, 0);
  });

  test('an F adds units but no points', () {
    expect([course(3, Grade.a), course(3, Grade.f)].cgpa, 2.5);
  });

  test('class of degree follows the CGPA', () {
    expect([course(3, Grade.a)].degreeClass, 'First Class');
    expect([course(1, Grade.a), course(1, Grade.b)].degreeClass, 'First Class');
    expect([course(3, Grade.b)].degreeClass, 'Second Class Upper');
    expect([course(3, Grade.c)].degreeClass, 'Second Class Lower');
    expect([course(3, Grade.d)].degreeClass, 'Third Class');
    expect([course(3, Grade.e)].degreeClass, 'Pass');
    expect([course(3, Grade.f)].degreeClass, 'Below pass');
  });
}
