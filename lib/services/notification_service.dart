import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart'; // Needed for background handler
import 'local_notification_manager.dart'; // Assuming this is correct

// =======================================================
// 1. FIX: TOP-LEVEL FUNCTION DEFINITION (Must be outside the class)
// This is the background handler.
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // IMPORTANT: You MUST initialize Firebase here for background messages to work.
  // It runs in a separate isolate (thread).
  await Firebase.initializeApp();
  print('Handling a background message: ${message.messageId}');
}
// =======================================================


class NotificationService {
  final _firebaseMessaging = FirebaseMessaging.instance;
  final _localNotificationManager = LocalNotificationManager();

  // =======================================================
  // 2. FIX: METHOD DEFINITION (Must be inside the class)
  // This is the private method to handle notification taps.
  void _handleMessageTap(RemoteMessage? message) {
    if (message == null) return;

    // Example: If the notification contains data telling us to go to the Recipe of the Day
    if (message.data.containsKey('recipe_id')) {
      // You would use Navigator here to go to the detail screen
      // Navigator.pushNamed(context, '/recipe-detail', arguments: message.data['recipe_id']);
      print('Navigating to recipe: ${message.data['recipe_id']}');
    }
  }
  // =======================================================


  Future<void> initNotifications() async {
    await _localNotificationManager.initialize();

    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission for notifications.');

      // 2. Setup Background/Terminated Message Handler
      // This refers to the top-level function defined above.
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      // 3. Get the FCM Device Token
      final token = await _firebaseMessaging.getToken();
      print('FCM Registration Token: $token');

      // 4. Handle Foreground Messages (App is open)
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print('Got a message whilst in the foreground!');
        print('Message data: ${message.data}');

        if (message.notification != null) {
          _localNotificationManager.showNotification(
            title: message.notification!.title ?? 'New Recipe Alert!',
            body: message.notification!.body ?? 'Check out today\'s special recipe.',
            payload: message.data.toString(),
          );
          print('Notification title: ${message.notification!.title}');
        }
      });

      // 5. Handle user tapping the notification
      // This refers to the private method defined inside this class.
      _firebaseMessaging.getInitialMessage().then(_handleMessageTap);
      FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageTap);
    }
  }
}