import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import 'add_subject_screen.dart';
import 'subject_list_screen.dart';
import 'summary_screen.dart';

/// Root screen with BottomNavigationBar and theme toggle.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  /// Returns the body widget for the given navigation index.
  static const List<Widget> _screens = [
    AddSubjectScreen(),
    SubjectListScreen(),
    SummaryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer2<NavigationProvider, ThemeProvider>(
      builder: (context, navProvider, themeProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Student Grade Tracker'),
            actions: [
              IconButton(
                icon: Icon(
                  themeProvider.themeMode == ThemeMode.light
                      ? Icons.dark_mode
                      : Icons.light_mode,
                ),
                tooltip: themeProvider.themeMode == ThemeMode.light
                    ? 'Switch to Dark Mode'
                    : 'Switch to Light Mode',
                onPressed: () {
                  themeProvider.toggleTheme();
                },
              ),
            ],
          ),
          body: _screens[navProvider.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: navProvider.currentIndex,
            onTap: (index) => navProvider.setIndex(index),
            selectedItemColor: theme.bottomNavigationBarTheme.selectedItemColor,
            unselectedItemColor:
                theme.bottomNavigationBarTheme.unselectedItemColor,
            backgroundColor:
                theme.bottomNavigationBarTheme.backgroundColor,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.add_circle_outline),
                activeIcon: Icon(Icons.add_circle),
                label: 'Add',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.list_alt),
                activeIcon: Icon(Icons.list_alt),
                label: 'List',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_outlined),
                activeIcon: Icon(Icons.bar_chart),
                label: 'Summary',
              ),
            ],
          ),
        );
      },
    );
  }
}
