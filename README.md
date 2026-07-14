# Student Grade Tracker

A Flutter application that allows students to track their subjects, marks, and grades. Built with **Provider** for state management and featuring a **light/dark theme** toggle.

## Features

- **Add Subject** — Enter a subject name and mark (0–100) with form validation.
- **Subject List** — View all subjects with name, mark, and grade. Swipe to delete.
- **Summary** — See total subjects, average mark, and overall grade — updates live.
- **Theme Toggle** — Switch between light and dark themes from the AppBar.

## Grade Scale

| Mark Range | Grade |
|------------|-------|
| 80–100     | A     |
| 65–79      | B     |
| 50–64      | C     |
| 0–49       | F     |

## Project Structure

```
lib/
  models/subject.dart              # Subject model with grade logic
  providers/subject_provider.dart  # SubjectProvider, ThemeProvider, NavigationProvider
  screens/add_subject_screen.dart  # Form to add a new subject
  screens/subject_list_screen.dart # Dismissible list of subjects
  screens/summary_screen.dart      # Summary stats (count, average, grade)
  screens/home_screen.dart         # BottomNavigationBar + theme toggle
  theme/app_themes.dart            # Custom light and dark ThemeData
  main.dart                        # App entry point with MultiProvider
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x or later)

### Run the App

```bash
# Clone the repository
git clone https://github.com/<your-username>/student-grade-tracker.git
cd student-grade-tracker

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Dependencies

- `flutter` — Flutter SDK
- `provider` — State management

## License

This project is for educational purposes.
