import 'package:shared_preferences/shared_preferences.dart';

class FavoritesStorage {
  static const String _favoritesKey = 'favorite_meal_ids';

  Future<Set<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> ids = prefs.getStringList(_favoritesKey) ?? [];
    return ids.toSet();
  }

  Future<bool> isFavorite(String mealId) async {
    final Set<String> ids = await getFavoriteIds();
    return ids.contains(mealId);
  }

  Future<void> addFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final Set<String> ids = await getFavoriteIds();
    ids.add(mealId);
    await prefs.setStringList(_favoritesKey, ids.toList());
  }

  Future<void> removeFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final Set<String> ids = await getFavoriteIds();
    ids.remove(mealId);
    await prefs.setStringList(_favoritesKey, ids.toList());
  }

  Future<bool> toggleFavorite(String mealId) async {
    final Set<String> ids = await getFavoriteIds();

    if (ids.contains(mealId)) {
      await removeFavorite(mealId);
      return false;
    }

    await addFavorite(mealId);
    return true;
  }
}
