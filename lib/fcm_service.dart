import 'package:firebase_messaging/firebase_messaging.dart';

class FCMService {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  Future<void> initialize({
    required void Function(RemoteMessage) onData,
  }) async {

    // 1. Permission request
    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // 2. Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      onData(message);
    });

    // 3. When user taps notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      onData(message);
    });

    // 4. App opened from terminated state
    final initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      onData(initialMessage);
    }
  }

  Future<String?> getToken() {
    return messaging.getToken();
  }
}