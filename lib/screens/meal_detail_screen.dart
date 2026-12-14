import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final Meal? initialMeal;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    this.initialMeal,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _favorites = FavoritesStorage();

  Meal? _meal;
  bool _isFavorite = false;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _meal = widget.initialMeal;
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    setState(() {
      _error = null;
      _isLoading = true;
      if (widget.initialMeal == null) {
        _meal = null;
      }
    });

    try {
      final results = await Future.wait([
        _api.fetchMealById(widget.mealId),
        _favorites.isFavorite(widget.mealId),
      ]);

      if (!mounted) return;
      setState(() {
        _meal = results[0] as Meal? ?? _meal;
        _isFavorite = results[1] as bool;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = 'Could not load meal details: $error';
        _isLoading = false;
      });
    }
  }

  Future<void> _toggleFavorite() async {
    final isFavorite = await _favorites.toggleFavorite(widget.mealId);
    if (!mounted) return;
    setState(() => _isFavorite = isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final mealName = _meal?.name.isNotEmpty == true
        ? _meal!.name
        : 'Meal Details';

    return Scaffold(
      appBar: AppBar(
        title: Text(mealName),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadDetails,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_meal == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Meal not found.', textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _loadDetails,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final meal = _meal!;
    final subtitleParts = <String>[];
    if (meal.category.isNotEmpty) subtitleParts.add(meal.category);
    if (meal.area.isNotEmpty) subtitleParts.add(meal.area);

    final count = meal.ingredients.length;

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        AspectRatio(
          aspectRatio: 16 / 10,
          child: meal.thumbnailUrl.isEmpty
              ? const _ImagePlaceholder()
              : Image.network(
                  meal.thumbnailUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const _ImagePlaceholder();
                  },
                ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (subtitleParts.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  subtitleParts.join(' • '),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
              const SizedBox(height: 20),
              Text(
                'Ingredients',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (count == 0)
                const Text('No ingredients listed.')
              else
                ...List.generate(count, (index) {
                  final measure = index < meal.measures.length
                      ? meal.measures[index]
                      : '';
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      measure.isEmpty
                          ? '• ${meal.ingredients[index]}'
                          : '• ${meal.ingredients[index]} — $measure',
                    ),
                  );
                }),
              const SizedBox(height: 20),
              Text(
                'Instructions',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (meal.instructions.isEmpty)
                const Text('No instructions available.')
              else
                ..._instructionSteps(meal.instructions).asMap().entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 14,
                          child: Text('${entry.key + 1}'),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(entry.value)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  List<String> _instructionSteps(String instructions) {
    final steps = instructions
        .split(RegExp(r'\r?\n'))
        .map((step) => step.trim())
        .where((step) => step.isNotEmpty)
        .toList();

    if (steps.length <= 1) {
      return [instructions.trim()];
    }
    return steps;
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant,
        size: 64,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
