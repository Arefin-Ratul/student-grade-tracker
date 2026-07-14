import 'dart:collection';

import 'package:flutter/material.dart';
import '../models/subject.dart';

/// Manages the list of subjects and provides summary calculations.
class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = [];

  /// Returns an unmodifiable view of the subjects list.
  UnmodifiableListView<Subject> get subjects =>
      UnmodifiableListView(_subjects);

  /// Adds a new subject and notifies listeners.
  void addSubject(String name, double mark) {
    _subjects.add(Subject(name: name, mark: mark));
    notifyListeners();
  }

  /// Removes a subject by index and notifies listeners.
  void removeSubject(int index) {
    _subjects.removeAt(index);
    notifyListeners();
  }

  /// Returns only subjects that are not failing, using .where().
  List<Subject> get passingSubjects =>
      _subjects.where((s) => s.grade != 'F').toList();

  /// Total number of subjects.
  int get totalSubjects => _subjects.length;

  /// Average mark across all subjects, using .map().
  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    final total =
        _subjects.map((s) => s.mark).reduce((a, b) => a + b);
    return total / _subjects.length;
  }

  /// Overall grade based on averageMark, using the same thresholds as Subject.
  String get overallGrade {
    final avg = averageMark;
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }
}

/// Manages the app's theme mode (light/dark toggle).
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  /// Current theme mode.
  ThemeMode get themeMode => _themeMode;

  /// Toggles between light and dark mode.
  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

/// Manages the selected navigation index for BottomNavigationBar.
class NavigationProvider extends ChangeNotifier {
  int _currentIndex = 0;

  /// Current selected tab index.
  int get currentIndex => _currentIndex;

  /// Sets the selected tab index.
  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
