import '../models/meal_summary.dart';

class FavoriteService {
  static final FavoriteService _instance = FavoriteService._internal();
  factory FavoriteService() => _instance;
  FavoriteService._internal();

  final List<MealSummary> _favorites = [];

  List<MealSummary> get favorites => _favorites;

  bool toggleFavorite(MealSummary meal) {
    final existingIndex = _favorites.indexWhere((m) => m.id == meal.id);

    if (existingIndex >= 0) {
      _favorites.removeAt(existingIndex);
      return false;
    } else {
      _favorites.add(meal);
      return true;
    }
  }

  bool isFavorite(MealSummary meal) {
    return _favorites.any((m) => m.id == meal.id);
  }
}