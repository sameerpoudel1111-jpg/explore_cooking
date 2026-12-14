import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  final MealApi _api = MealApi();
  final FavoritesStorage _favorites = FavoritesStorage();

  List<Meal>? _results;
  Set<String> _favoriteIds = {};
  bool _isLoading = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final query = _controller.text.trim();
    if (query.isEmpty) {
      setState(() {
        _results = null;
        _error = null;
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a meal name to search')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _results = null;
    });

    try {
      final results = await _api.searchMeals(query);
      final favoriteIds = await _favorites.getFavoriteIds();
      if (!mounted) return;
      setState(() {
        _results = results;
        _favoriteIds = favoriteIds;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not search meals: $error';
        _isLoading = false;
      });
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
        builder: (_) => MealDetailScreen(mealId: meal.id, initialMeal: meal),
      ),
    );
    await _refreshFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
            decoration: InputDecoration(
              hintText: 'Search for a meal',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                onPressed: _search,
                icon: const Icon(Icons.search),
                tooltip: 'Search',
              ),
            ),
          ),
        ),
        Expanded(child: _buildResults()),
      ],
    );
  }

  Widget _buildResults() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return _MessageView(message: _error!, onRetry: _search);
    }

    if (_results == null) {
      return const Center(
        child: Text('Enter a meal name to start searching'),
      );
    }

    if (_results!.isEmpty) {
      return const _MessageView(message: 'No meals found');
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: _results!.length,
      itemBuilder: (context, index) {
        final meal = _results![index];
        return MealCard(
          meal: meal,
          onTap: () => _openMeal(meal),
          isFavorite: _favoriteIds.contains(meal.id),
          onFavoriteToggle: () => _toggleFavorite(meal.id),
        );
      },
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
