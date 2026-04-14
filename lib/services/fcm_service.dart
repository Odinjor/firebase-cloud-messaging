import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FCMService {
  final FirebaseMessaging messaging = FirebaseMessaging.instance;

  Future<void> initialize({required void Function(RemoteMessage) onData}) async {
    // Listen to foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('\n========== FOREGROUND MESSAGE ==========');
      debugPrint('Message ID: ${message.messageId}');
      debugPrint('Title: ${message.notification?.title}');
      debugPrint('Body: ${message.notification?.body}');
      debugPrint('Data: ${message.data}');
      debugPrint('========================================\n');
      onData(message);
    });

    // Listen to messages when app is opened from notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('\n========== APP OPENED FROM NOTIFICATION ==========');
      debugPrint('Message ID: ${message.messageId}');
      debugPrint('Title: ${message.notification?.title}');
      debugPrint('Body: ${message.notification?.body}');
      debugPrint('Data: ${message.data}');
      debugPrint('================================================\n');
      onData(message);
    });

    // Handle initial message (app was terminated)
    final initialMessage = await messaging.getInitialMessage();
    if (initialMessage != null) {
      debugPrint('\n========== INITIAL MESSAGE (APP TERMINATED) ==========');
      debugPrint('Message ID: ${initialMessage.messageId}');
      debugPrint('Title: ${initialMessage.notification?.title}');
      debugPrint('Body: ${initialMessage.notification?.body}');
      debugPrint('Data: ${initialMessage.data}');
      debugPrint('=====================================================\n');
      onData(initialMessage);
    }
  }

  Future<String?> getToken() {
    return messaging.getToken();
  }
}