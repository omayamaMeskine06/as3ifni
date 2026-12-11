
import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';



// Runs in its own isolate when the app is in the background.
@pragma('vm:entry-point')
Future<void> firebaseBackgroundHandler(RemoteMessage message) async {
  debugPrint(
    'Background message ${message.messageId}: ${message.data}',
  );
}

class FcmService {
  // Allows notification taps to navigate without BuildContext.
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  // Allows foreground messages to display SnackBars.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  static const String topic = 'safety_tips';

  static final FlutterLocalNotificationsPlugin _local =
      FlutterLocalNotificationsPlugin();

  // Must match the channel ID in AndroidManifest.xml.
  static const AndroidNotificationChannel _channel =
      AndroidNotificationChannel(
    'as3ifni_messages',
    'As3ifni messages',
    importance: Importance.high,
  );

  static Future<void> init() async {
    FirebaseMessaging.onBackgroundMessage(firebaseBackgroundHandler);

    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    // Initialize local notifications.
    await _local.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
      onDidReceiveNotificationResponse: (response) {
        final payload = response.payload;
        if (payload == null) return;

        final data = jsonDecode(payload);
        if (data is Map<String, dynamic>) {
          _openScreen(data);
        }
      },
    );

    // Create the Android notification channel.
    await _local
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    // (1) App is open: display a Snackbar.
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification == null) return;

      messengerKey.currentState?.showSnackBar(
        SnackBar(
          content: Text(
            '${notification.title ?? ''}\n'
            '${notification.body ?? ''}',
          ),
        ),
      );
    });

    // (2) App is in the background: user taps the notification.
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      _openScreen({
        ...message.data,
        'body': message.notification?.body,
      });
    });

    // (3) App was terminated: notification tap starts the app.
    final initialMessage = await messaging.getInitialMessage();

    if (initialMessage != null) {
      _openScreen({
        ...initialMessage.data,
        'body': initialMessage.notification?.body,
      });
    }

    // Print the FCM token and subscribe to the topic.
    debugPrint('FCM token: ${await messaging.getToken()}');

    await messaging.subscribeToTopic(topic);
  }

  // Opens the actual News page.
  static void _openScreen(Map<String, dynamic> data) {
    if (data['screen'] != 'news') return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.pushNamed('/news');
    });
  }
}
