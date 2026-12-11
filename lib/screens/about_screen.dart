import 'package:material_ui/material_ui.dart';

import '../app_info.dart';

/// About screen: my name, student ID and photo (like the Name Card app).
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  AppInfo.photoPath,
                  width: 140,
                  height: 140,
                  fit: BoxFit.cover,
                  // If the photo file is missing, show an icon instead.
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.person, size: 140),
                ),
              ),
              const SizedBox(height: 16),
              Text(AppInfo.studentName, style: textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text('Student ID: ${AppInfo.studentId}',
                  style: textTheme.titleMedium),
              const SizedBox(height: 24),
              const Text(
                '${AppInfo.appName}\n'
                'Final project for Mobile App Design (2026-2)\n'
                'Recipe data from TheMealDB',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
