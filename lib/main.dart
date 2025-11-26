import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'services/api_service.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  final ApiService api = ApiService();


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MealDB Recipes',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
      ),
      home: CategoriesScreen(apiService: api),
    );
  }
}