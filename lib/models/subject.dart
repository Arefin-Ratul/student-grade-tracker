/// Represents a subject with a name, mark, and calculated grade.
class Subject {
  final String name;
  final double _mark;

  Subject({required this.name, required double mark}) : _mark = mark;

  /// Public getter for the private mark field.
  double get mark => _mark;

  /// Returns a letter grade based on the mark.
  String get grade {
    if (_mark >= 80) return 'A';
    if (_mark >= 65) return 'B';
    if (_mark >= 50) return 'C';
    return 'F';
  }
}
