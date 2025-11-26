class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumb;
  final String youtubeUrl;
  final List<Map<String, String>> ingredients;


  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumb,
    required this.youtubeUrl,
    required this.ingredients,
  });


  factory MealDetail.fromJson(Map<String, dynamic> json) {
    List<Map<String, String>> ingr = [];
    for (int i = 1; i <= 20; i++) {
      final ingKey = 'strIngredient\$i';
      final measKey = 'strMeasure\$i';
      final ing = (json[ingKey] as String?)?.trim();
      final meas = (json[measKey] as String?)?.trim();
      if (ing != null && ing.isNotEmpty) {
        ingr.add({'ingredient': ing, 'measure': meas ?? ''});
      }
    }


    return MealDetail(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumb: json['strMealThumb'] ?? '',
      youtubeUrl: json['strYoutube'] ?? '',
      ingredients: ingr,
    );
  }
}