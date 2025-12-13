import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationManager {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  // Define the channel ID used in AndroidManifest.xml
  static const String channelId = "high_importance_channel";

  Future<void> initialize() async {
    // 1. Android Settings
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    // 2. iOS Settings (minimal setup)
    const DarwinInitializationSettings initializationSettingsDarwin =
    DarwinInitializationSettings();

    // 3. Combined Initialization
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    // The onDidReceiveNotificationResponse handles user tap on the notification
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) async {
        // You would handle navigation here if using Local Notifications for taps
      },
    );
  }

  // 4. Method to show the notification
  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    // Define the Android Notification Details (using the channel defined above)
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      channelId, // Must match the value in AndroidManifest.xml
      'High Importance Notifications',
      channelDescription: 'This channel is used for important recipe app notifications.',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);

    // Show the notification. The ID should be unique (e.g., use a timestamp).
    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      platformChannelSpecifics,
      payload: payload,
    );
  }
}