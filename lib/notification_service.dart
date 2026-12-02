import 'dart:convert';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'firebase_options.dart';
import 'notification_detail_screen.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

class NotificationService {
  NotificationService._();

  static final navigatorKey = GlobalKey<NavigatorState>();
  static final _local = FlutterLocalNotificationsPlugin();
  static const _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'Notifikasi Penting',
    description: 'Notifikasi dari Firebase Cloud Messaging',
    importance: Importance.high,
  );

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> initialize() async {
    try {
      final messaging = FirebaseMessaging.instance;
      await _local.initialize(
        const InitializationSettings(
          android: AndroidInitializationSettings('ic_notification'),
        ),
        onDidReceiveNotificationResponse: (response) {
          _openLocalPayload(response.payload);
        },
      );
      await _local
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_channel);

      FirebaseMessaging.onMessage.listen(_showForeground);
      FirebaseMessaging.onMessageOpenedApp.listen(
        (message) => _openDetail(_messageData(message)),
      );

      final initialMessage = await messaging.getInitialMessage();
      if (initialMessage != null) {
        _openDetail(_messageData(initialMessage));
      } else {
        final launch = await _local.getNotificationAppLaunchDetails();
        if (launch?.didNotificationLaunchApp ?? false) {
          _openLocalPayload(launch?.notificationResponse?.payload);
        }
      }

      final settings = await messaging.requestPermission();
      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        await messaging.subscribeToTopic('kelas');
      }
    } catch (error) {
      debugPrint('Inisialisasi notifikasi gagal: $error');
    }
  }

  static Future<void> _showForeground(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    try {
      await _local.show(
        message.messageId?.hashCode ?? message.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            channelDescription: _channel.description,
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        payload: jsonEncode(_messageData(message)),
      );
    } catch (error) {
      debugPrint('Gagal menampilkan notifikasi: $error');
    }
  }

  static Map<String, dynamic> _messageData(RemoteMessage message) => {
    ...message.data,
    'title': message.notification?.title ?? message.data['title'],
    'body': message.notification?.body ?? message.data['body'],
  };

  static void _openLocalPayload(String? payload) {
    if (payload == null) return;
    try {
      final data = jsonDecode(payload);
      if (data is Map<String, dynamic>) _openDetail(data);
    } on FormatException {
      debugPrint('Payload notifikasi tidak valid.');
    }
  }

  static void _openDetail(Map<String, dynamic> data) {
    navigatorKey.currentState?.push<void>(
      MaterialPageRoute(builder: (_) => NotificationDetailScreen(data: data)),
    );
  }
}
