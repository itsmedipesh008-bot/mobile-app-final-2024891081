import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';

/// Shows the full recipe of one meal, with a heart button for favorites.
class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final String mealName; // shown in the app bar while loading

  const MealDetailScreen({
    super.key,
    required this.mealId,
    required this.mealName,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  bool _isLoading = true;
  String? _error;
  Meal? _meal; // null until the recipe is loaded
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final meal = await _api.fetchMealDetail(widget.mealId);
      final isFavorite = await _storage.isFavorite(widget.mealId);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _isFavorite = isFavorite;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load the recipe.\nCheck your internet connection.';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final meal = _meal;
    if (meal == null) return;
    final nowFavorite = await _storage.toggleFavorite(meal);
    if (!mounted) return;
    setState(() {
      _isFavorite = nowFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(nowFavorite
            ? 'Added to favorites'
            : 'Removed from favorites'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? widget.mealName),
        actions: [
          // Only show the heart after the recipe has loaded.
          if (_meal != null)
            IconButton(
              icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : null,
              ),
              tooltip: _isFavorite ? 'Remove favorite' : 'Add favorite',
              onPressed: _toggleFavorite,
            ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _loadMeal);
    }
    final meal = _meal!;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      children: [
        Image.network(
          meal.thumbnail,
          height: 250,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              const SizedBox(height: 250, child: Icon(Icons.broken_image, size: 64)),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(meal.name, style: textTheme.headlineSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.restaurant_menu, size: 18),
                    label: Text(meal.category ?? 'Unknown'),
                  ),
                  Chip(
                    avatar: const Icon(Icons.public, size: 18),
                    label: Text(meal.area ?? 'Unknown'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Ingredients', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              // One row per ingredient, with a bullet.
              for (final ingredient in meal.ingredients)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('•  $ingredient'),
                ),
              const SizedBox(height: 16),
              Text('Instructions', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(meal.instructions ?? 'No instructions available.'),
            ],
          ),
        ),
      ],
    );
  }
}
