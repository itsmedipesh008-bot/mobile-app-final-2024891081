import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';

/// One row in a list of meals: thumbnail + name.
/// Used on the meal list, search, and favorites screens.
class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const MealCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            meal.thumbnail,
            width: 64,
            height: 64,
            fit: BoxFit.cover,
            // If the image cannot load (no internet), show an icon
            // instead of an error.
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox(width: 64, height: 64, child: Icon(Icons.broken_image)),
          ),
        ),
        title: Text(meal.name),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
