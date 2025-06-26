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

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  Stripe.publishableKey = stripePK;
  await AuthService.init();

  await PushNotificationService().initialize();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((
    value,
  ) {
    Logger.init(kReleaseMode ? LogMode.live : LogMode.debug);
    runApp(const MyApp());
  });
}

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Avoid duplicate initialization in background handler
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp();
  }

  log("Handling a background message: ${message.messageId}");
}