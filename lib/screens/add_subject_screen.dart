import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';

/// Screen with a form to add a new subject (name + mark).
class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController();
    final markController = TextEditingController();
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            Text(
              'Add a New Subject',
              style: theme.textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),

            // Subject name field
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Subject Name',
                prefixIcon: Icon(
                  Icons.book,
                  color: theme.colorScheme.primary,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a subject name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Mark field
            TextFormField(
              controller: markController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Mark (0–100)',
                prefixIcon: Icon(
                  Icons.grade,
                  color: theme.colorScheme.primary,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a mark';
                }
                final mark = double.tryParse(value.trim());
                if (mark == null) {
                  return 'Please enter a valid number';
                }
                if (mark < 0 || mark > 100) {
                  return 'Mark must be between 0 and 100';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),

            // Submit button
            ElevatedButton.icon(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final name = nameController.text.trim();
                  final mark = double.parse(markController.text.trim());
                  context.read<SubjectProvider>().addSubject(name, mark);
                  nameController.clear();
                  markController.clear();
                  formKey.currentState!.reset();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$name added successfully!'),
                      backgroundColor: theme.colorScheme.primary,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.add),
              label: const Text('Add Subject'),
            ),
          ],
        ),
      ),
    );
  }
}
