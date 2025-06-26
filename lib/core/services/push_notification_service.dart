import 'dart:developer';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../features/notification/controller/notification_controller.dart';

class PushNotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();
  static String? fcmToken;

  /// Initialize Push Notification Service
  Future<void> initialize() async {
    /// Request permission for iOS and Android
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log("User granted permission for push notifications");
    } else {
      log("User denied or has not granted permission");
    }

    /// Get FCM Token (Optional: Use this for testing with FCM API)
    String? token = await _firebaseMessaging.getToken();
    log("FCM Token: $token");
    fcmToken = token;

    /// Set foreground notification presentation options
    await _firebaseMessaging.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    /// Create Android Notification Channel
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'channel_id', // Must match AndroidNotificationDetails
      'channel_name', // Must match AndroidNotificationDetails
      description: 'Channel for push notifications',
      importance: Importance.high,
    );

    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    /// Initialize Local Notification Settings
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    // Use DarwinInitializationSettings for iOS
    final DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    final InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsDarwin,
        );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        log("Local notification clicked: ${response.payload}");
        _navigateToScreenFromLocal();
      },
    );

    /// Handle Foreground Notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      log("Received a foreground message: ${message.notification?.title}");
      _showNotification(message);

      if (Get.isRegistered<NotificationController>()) {
        Get.find<NotificationController>().onNewNotificationReceived();
      }
    });

    /// Handle Background and Terminated State Notifications
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      log("User clicked on a notification while the app was in background.");
      _navigateToScreen(message);
    });

    /// Handle Notification Click When App Was Terminated
    FirebaseMessaging.instance.getInitialMessage().then((
      RemoteMessage? message,
    ) {
      if (message != null) {
        log("Notification clicked when app was terminated.");
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _navigateToScreen(message);
        });
      }
    });
  }

  /// Show Local Notification
  Future<void> _showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
          'channel_id', // Must match the channel ID above
          'channel_name', // Must match the channel name above
          channelDescription: 'Channel for push notifications',
          importance: Importance.high,
          priority: Priority.high,
          showWhen: true,
        );

    // Use DarwinNotificationDetails for iOS
    final DarwinNotificationDetails darwinPlatformChannelSpecifics =
        DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        );

    final NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: darwinPlatformChannelSpecifics,
    );

    await _flutterLocalNotificationsPlugin.show(
      0,
      message.notification?.title ?? 'New Notification',
      message.notification?.body ?? 'You have a new message',
      platformChannelSpecifics,
      payload: message.data['screen'] ?? 'notification_screen',
    );
  }

  /// Handle Navigation for Notification Clicks
  void _navigateToScreen(RemoteMessage message) {
    // Example: Navigate based on message data
    final String? screen = message.data['screen'];
    if (screen != null && navigatorKey.currentState != null) {
      navigatorKey.currentState!.pushNamed(screen);
    } else {
      navigatorKey.currentState?.push(
        MaterialPageRoute(
          builder:
              (context) => const Scaffold(
                body: Center(child: Text('Notification Screen')),
              ),
          // Replace with your actual screen, e.g., EnterPriseNotificationScreen
        ),
      );
    }
  }

  /// Handle Local Notification Clicks
  void _navigateToScreenFromLocal() {
    navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder:
            (context) => const Scaffold(
              body: Center(child: Text('Notification Screen')),
            ),
        // Replace with your actual screen, e.g., EnterPriseNotificationScreen
      ),
    );
  }
}
