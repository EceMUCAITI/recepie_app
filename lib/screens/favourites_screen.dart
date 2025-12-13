import 'package:flutter/material.dart';
import '../models/meal_summary.dart';
import '../widgets/meal_grid_tile.dart';
import '../services/favorites_service.dart';


class FavoritesScreen extends StatefulWidget { // Change to StatefulWidget
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Read the favorites list directly from the service when the widget builds
  final favoriteService = FavoriteService();

  @override
  Widget build(BuildContext context) {
    // Use the list from the service
    final favorites = favoriteService.favorites;

    return Scaffold(
      appBar: AppBar(title: Text('Favorite Meals')),
      body: favorites.isEmpty
          ? Center(child: Text('No favorite meals yet'))
          : GridView.builder(
        padding: const EdgeInsets.all(8),

        // ⬅️ ADDED REQUIRED PARAMETER HERE
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // You can adjust this number for more columns
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 3 / 4, // Adjusts item size for recipe cards
        ),

        itemCount: favorites.length,
        itemBuilder: (ctx, i) {
          return MealGridTile(meal: favorites[i]);
        },
      ),
    );
  }
}