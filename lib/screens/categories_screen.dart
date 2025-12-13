import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';
import 'favourites_screen.dart';
import 'meals_by_category_screen.dart';
import 'meal_detail_screen.dart';


class CategoriesScreen extends StatefulWidget {
  final ApiService apiService;
  CategoriesScreen({required this.apiService});


  @override
  _CategoriesScreenState createState() => _CategoriesScreenState();
}


class _CategoriesScreenState extends State<CategoriesScreen> {
  late Future<List<Category>> _future;
  List<Category> _all = [];
  List<Category> _filtered = [];
  String _query = '';


  @override
  void initState() {
    super.initState();
    _future = widget.apiService.fetchCategories();
    _future.then((value) {
      setState(() {
        _all = value;
        _filtered = _all;
      });
    });
  }


  void _onSearch(String q) {
    q = q.toLowerCase();
    setState(() {
      _query = q;
      _filtered = _all.where((c) => c.name.toLowerCase().contains(q)).toList();
    });
  }
  void _openRandom() async {
    final meal = await widget.apiService.fetchRandomMeal();
    if (meal != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meal.id, apiService: widget.apiService, preloaded: meal)),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Categories'),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritesScreen()),
              );
            },
          ),
          IconButton(
            tooltip: 'Random meal',
            icon: Icon(Icons.shuffle),
            onPressed: _openRandom,
          ),
        ],
      ),

      body: FutureBuilder<List<Category>>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: \${snapshot.error}'));
              }
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search categories'),
                      onChanged: _onSearch,
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(8.0),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 3/4,
                      ),
                      itemCount: _filtered.length,
                      itemBuilder: (ctx, i) {
                        final cat = _filtered[i];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => MealsByCategoryScreen(category: cat.name, apiService: widget.apiService)),
                            );
                          },
                          child: CategoryCard(category: cat),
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