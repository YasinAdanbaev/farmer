import 'dart:async';
// import 'dart:io';

// import 'package:farmer/core/local_storage/storage.dart';
// import 'package:farmer/core/services/auth/device_register_data_source.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

typedef FCMListener = void Function(RemoteMessage message);

class NotificationService {
  static Future<void> start() async {
    await grantPermission();
    startListening();
  }

  /// Sets the fcm token, saves device as registered and registers the token
  /// to the server.
  ///
  /// ***This method never throws an error due to firebase service status.***
  static Future<void> setToken([String? fcmToken]) async {
    // final storage = Storage();

    try {
      ///  uncomment this line when the server is ready
      // final token = fcmToken ?? await FirebaseMessaging.instance.getToken();
      final token = fcmToken ?? "qqqqqqq";

      if (token.isNotEmpty == true) {
        // await storage.saveFcmToken(token);
        // storage.saveDeviceRegistered(true);
        // await DeviceRegisterDataSource().registerFCMToken(token);
      }
    } catch (_) {}
  }

  static Future<void> grantPermission() async {
    final settings = await FirebaseMessaging.instance.requestPermission();

    if (settings.authorizationStatus != AuthorizationStatus.authorized) {
      await Permission.notification.request();
    }
  }

  /// Adds listeners for foreground and background notifications.
  static void startListening() async {
    _listenUpdates();
    // final localNotifications = FlutterLocalNotificationsPlugin();
    // const channel = AndroidNotificationChannel(
    //   'high_importance_channel',
    //   'High Importance Notifications',
    //   description: 'This channel is used for important notifications.',
    //   importance: Importance.max,
    //   playSound: true,
    // );

    // final notificationDetails = NotificationDetails(
    //   android: AndroidNotificationDetails(
    //     importance: Importance.max,
    //     priority: Priority.high,
    //     channel.id,
    //     channel.name,
    //     channelDescription: channel.description,
    //     // TODO: update icon
    //     icon: "mipmap/ic_launcher",
    //     playSound: true,
    //     enableVibration: true,
    //   ),
    //   iOS: const DarwinNotificationDetails(
    //     presentAlert: true,
    //     presentSound: true,
    //   ),
    // );

    // if (Platform.isAndroid) {
    //   await localNotifications
    //       .resolvePlatformSpecificImplementation<
    //           AndroidFlutterLocalNotificationsPlugin>()
    //       ?.createNotificationChannel(channel);
    // }

    // await FirebaseMessaging.instance
    //     .setForegroundNotificationPresentationOptions(
    //   alert: true,
    //   badge: false,
    //   sound: true,
    // );
    // FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    //   final notification = message.notification;

    //   if (notification != null) {
    //     localNotifications.show(
    //       notification.hashCode,
    //       notification.title,
    //       notification.body,
    //       notificationDetails,
    //     );
    //   }
    // });
    // FirebaseMessaging.onBackgroundMessage(backgroundMessageHandler);
  }

  static Future<void> _listenUpdates() async {
    // FirebaseMessaging.instance.onTokenRefresh.listen(setToken);
  }
}

//Recieve message when app is in bg.
@pragma('vm:entry-point')
Future<void> backgroundMessageHandler(RemoteMessage message) async {}
