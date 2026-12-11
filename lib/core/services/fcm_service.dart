import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// Runs in its own isolate when the app is closed and a message arrives.
// It must be a top-level function, and the pragma stops the compiler from
// deleting it, because nothing in our code calls it directly.
@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background message ${message.messageId}: ${message.data}');
}

class FcmService {
  // Lets us show a message on screen from code that has no BuildContext.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  // Every phone that subscribes to this topic receives its messages.
  static const String topic = 'safety_tips';

  static Future<void> init() async {
    final messaging = FirebaseMessaging.instance;

    // 1. Ask the user for permission (shows a dialog on Android 13+).
    await messaging.requestPermission();

    // 2. The token is this phone's address. Copy it from the console
    //    to send a test message to this phone only.
    debugPrint('FCM token: ${await messaging.getToken()}');

    // 3. Subscribe this phone to the topic: one message reaches everyone.
    await messaging.subscribeToTopic(topic);

    // 4. Register the handler for when the app is closed or in background.
    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);

    // 5. App is open: Android shows nothing by itself, so show it in the app.
    FirebaseMessaging.onMessage.listen((message) {
      final n = message.notification;
      if (n == null) return;
      messengerKey.currentState?.showSnackBar(
        SnackBar(content: Text('${n.title ?? ''}\n${n.body ?? ''}')),
      );
    });
  }
}