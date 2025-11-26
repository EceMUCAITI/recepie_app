import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/meal_summary.dart';


class MealGridTile extends StatelessWidget {
  final MealSummary meal;
  MealGridTile({required this.meal});


  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 7,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
              child: CachedNetworkImage(
                imageUrl: meal.thumb,
                fit: BoxFit.cover,
                placeholder: (ctx, url) => Center(child: CircularProgressIndicator()),
                errorWidget: (ctx, url, err) => Icon(Icons.broken_image),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(meal.name, style: TextStyle(fontSize: 14), overflow: TextOverflow.ellipsis, maxLines: 2),
            ),
          ),
        ],
      ),
    );
  }
}