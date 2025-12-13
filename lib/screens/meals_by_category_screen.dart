import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_summary.dart';
import '../widgets/meal_grid_tile.dart';
import 'meal_detail_screen.dart';
import '../services/favorites_service.dart';


class MealsByCategoryScreen extends StatefulWidget {
  final String category;
  final ApiService apiService;
  MealsByCategoryScreen({required this.category, required this.apiService});


  @override
  _MealsByCategoryScreenState createState() => _MealsByCategoryScreenState();
}


class _MealsByCategoryScreenState extends State<MealsByCategoryScreen> {
  late Future<List<MealSummary>> _future;
  List<MealSummary> _all = [];
  List<MealSummary> _filtered = [];


  @override
  void initState() {
    super.initState();
    _future = widget.apiService.fetchMealsByCategory(widget.category);
    _future.then((value) {
      setState(() {
        _all = value;
        _filtered = _all;
      });
    });
  }


  void _onSearch(String q) async {
    q = q.trim();
    if (q.isEmpty) {
      setState(() => _filtered = _all);
      return;
    }
    final results = await widget.apiService.searchMeals(q);
    setState(() {
      _filtered = results.where((m) => m.name.toLowerCase().contains(q.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: FutureBuilder<List<MealSummary>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text('Error: \${snapshot.error}'));


          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search meals in this category'),
                  onSubmitted: _onSearch,
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(8.0),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 3/4,
                  ),
                  itemCount: _filtered.length,
                  itemBuilder: (ctx, i) {
                    final meal = _filtered[i];

                    return Stack(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MealDetailScreen(
                                  mealId: meal.id,
                                  apiService: widget.apiService,
                                ),
                              ),
                            );
                          },
                          child: MealGridTile(meal: meal),
                        ),

                        Positioned(
                          top: 8,
                          right: 8,
                          child: IconButton(
                            icon: Icon(
                              meal.isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              setState(() {
                                final isNowFavorite = FavoriteService().toggleFavorite(meal);
                                meal.isFavorite = isNowFavorite;
                              });
                              // later: save to Firebase
                            },
                          ),
                        ),
                      ],
                    );
                  },

                ),
              ),
            ],
          );
        },
      ),
    );
  }
}