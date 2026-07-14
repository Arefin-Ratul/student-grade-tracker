import 'package:flutter_test/flutter_test.dart';
import 'package:student_grade_tracker/models/subject.dart';

void main() {
  group('Subject model', () {
    test('grade returns A for mark >= 80', () {
      final subject = Subject(name: 'Math', mark: 85);
      expect(subject.grade, 'A');
    });

    test('grade returns B for mark >= 65', () {
      final subject = Subject(name: 'Science', mark: 70);
      expect(subject.grade, 'B');
    });

    test('grade returns C for mark >= 50', () {
      final subject = Subject(name: 'English', mark: 55);
      expect(subject.grade, 'C');
    });

    test('grade returns F for mark < 50', () {
      final subject = Subject(name: 'History', mark: 30);
      expect(subject.grade, 'F');
    });
  });
}
