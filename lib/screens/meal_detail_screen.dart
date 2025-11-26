import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';


class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final ApiService apiService;
  final MealDetail? preloaded; // optional, for random meal


  MealDetailScreen({required this.mealId, required this.apiService, this.preloaded});


  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}


class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<MealDetail?> _future;


  @override
  void initState() {
    super.initState();
    if (widget.preloaded != null) {
      _future = Future.value(widget.preloaded);
    } else {
      _future = widget.apiService.fetchMealDetail(widget.mealId);
    }
  }
  void _openYoutube(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Recipe')),
      body: FutureBuilder<MealDetail?>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text('Error: \${snapshot.error}'));
          final meal = snapshot.data;
          if (meal == null) return Center(child: Text('Meal not found'));


          return SingleChildScrollView(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (meal.thumb.isNotEmpty)
                  Image.network(meal.thumb, fit: BoxFit.cover),
                SizedBox(height: 12),
                Text(meal.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('Category: \${meal.category} Area: \${meal.area}'),
                SizedBox(height: 12),
                Text('Ingredients', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ...meal.ingredients.map((ing) => ListTile(
                  dense: true,
                  title: Text(ing['ingredient'] ?? ''),
                  trailing: Text(ing['measure'] ?? ''),
                )),
                SizedBox(height: 12),
                Text('Instructions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text(meal.instructions),
                SizedBox(height: 12),
                if (meal.youtubeUrl.isNotEmpty)
                  ElevatedButton.icon(
                    onPressed: () => _openYoutube(meal.youtubeUrl),
                    icon: Icon(Icons.play_arrow),
                    label: Text('Watch on YouTube'),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}