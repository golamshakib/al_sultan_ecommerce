import 'dart:developer';
import 'package:al_sultan_ecommerce/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'app.dart';
import 'core/services/Auth_service.dart';
import 'core/services/push_notification_service.dart';
import 'core/utils/constants/stripe_keys.dart';
import 'core/utils/logging/loggerformain.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with error handling
  await initializeFirebase();

  // Set up background message handler
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initialize Stripe
  Stripe.publishableKey = stripePK;

  // Initialize services
  await AuthService.init();
  await PushNotificationService().initialize();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    value,
  ) {
    Logger.init(kReleaseMode ? LogMode.live : LogMode.debug);
    runApp(const MyApp());
  });
}

Future<void> initializeFirebase() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    log('Firebase initialized successfully');
  } catch (e) {
    log('Firebase initialization failed: $e');

    // Retry initialization after a delay
    await Future.delayed(const Duration(seconds: 2));

    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform,
        );
        log('Firebase initialized successfully on retry');
      }
    } catch (retryError) {
      log('Firebase initialization failed on retry: $retryError');
      // You might want to show an error dialog or handle this gracefully
    }
  }
}

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
    log("Handling a background message: ${message.messageId}");
  } catch (e) {
    log("Error in background message handler: $e");
  }
}
