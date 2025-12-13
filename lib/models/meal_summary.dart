class MealSummary {
  final String id;
  final String name;
  final String thumb;

  bool isFavorite; // ❤️ ADD THIS

  MealSummary({
    required this.id,
    required this.name,
    required this.thumb,
    this.isFavorite = false, // ❤️ DEFAULT VALUE
  });

  factory MealSummary.fromJson(Map<String, dynamic> json) {
    return MealSummary(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumb: json['strMealThumb'] ?? '',
      isFavorite: false, // ❤️ optional, but explicit
    );
  }
}
