import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';

class MealListScreen extends StatefulWidget {
  final Category category;

  const MealListScreen({super.key, required this.category});

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _favorites = FavoritesStorage();

  List<Meal>? _meals;
  Set<String> _favoriteIds = {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _meals = null;
      _error = null;
    });

    try {
      final results = await Future.wait([
        _api.fetchMealsByCategory(widget.category.name),
        _favorites.getFavoriteIds(),
      ]);

      if (!mounted) return;
      setState(() {
        _meals = results[0] as List<Meal>;
        _favoriteIds = results[1] as Set<String>;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = 'Could not load meals: $error');
    }
  }

  Future<void> _refreshFavorites() async {
    final ids = await _favorites.getFavoriteIds();
    if (!mounted) return;
    setState(() => _favoriteIds = ids);
  }

  Future<void> _toggleFavorite(String mealId) async {
    await _favorites.toggleFavorite(mealId);
    await _refreshFavorites();
  }

  Future<void> _openMeal(Meal meal) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(meal.name)),
          body: const Center(child: Text('Meal details')),
        ),
      ),
    );
    await _refreshFavorites();
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.category.name)),
        body: _MessageView(message: _error!, onRetry: _loadMeals),
      );
    }

    if (_meals == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.category.name)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_meals!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.category.name)),
        body: const _MessageView(message: 'No meals found'),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _meals!.length,
        itemBuilder: (context, index) {
          final meal = _meals![index];
          return MealCard(
            meal: meal,
            onTap: () => _openMeal(meal),
            isFavorite: _favoriteIds.contains(meal.id),
            onFavoriteToggle: () => _toggleFavorite(meal.id),
          );
        },
      ),
    );
  }
}

class _MessageView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const _MessageView({required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            if (onRetry != null) ...[
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
