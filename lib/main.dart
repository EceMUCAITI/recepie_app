import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'services/api_service.dart';
import 'services/notification_service.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await NotificationService().initNotifications();
  runApp( MyApp());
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