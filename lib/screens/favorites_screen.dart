import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage _favorites = FavoritesStorage();
  final MealApi _api = MealApi();

  List<Meal>? _meals;
  Set<String> _favoriteIds = {};
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _meals = null;
      _error = null;
    });

    try {
      final ids = await _favorites.getFavoriteIds();
      final meals = <Meal>[];

      for (final id in ids) {
        final meal = await _api.fetchMealById(id);
        if (meal != null) meals.add(meal);
      }

      if (!mounted) return;
      setState(() {
        _favoriteIds = ids;
        _meals = meals;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = 'Could not load favorites: $error');
    }
  }

  Future<void> _toggleFavorite(String mealId) async {
    await _favorites.toggleFavorite(mealId);
    await _loadFavorites();
  }

  Future<void> _openMeal(Meal meal) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => MealDetailScreen(mealId: meal.id, initialMeal: meal),
      ),
    );
    await _loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return _MessageView(message: _error!, onRetry: _loadFavorites);
    }

    if (_meals == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_meals!.isEmpty) {
      return const _MessageView(message: 'No favorite meals yet');
    }

    return RefreshIndicator(
      onRefresh: _loadFavorites,
      child: ListView.builder(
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
              ElevatedButton(onPressed: onRetry, child: const Text('Retry')),
            ],
          ],
        ),
      ),
    );
  }
}
