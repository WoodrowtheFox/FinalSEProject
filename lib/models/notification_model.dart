import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'dart:async';

class NotificationModel {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    tz.initializeTimeZones(); //initialize timezone data, hardcode to this timezone
    tz.setLocalLocation(tz.getLocation('America/Chicago'));

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings(
          '@mipmap/ic_launcher',
        ); // Use the app icon as the notification icon

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(
      settings,
    ); // Initialize the notifications plugin with the specified settings

  
  }

static Timer? _timer; // Timer for repeating notifications

static Future<void> startRepeatingNotification() async { // Start a timer that triggers notification every 15 seconds
    _timer = Timer.periodic(const Duration(seconds: 15), (timer)  {
        if (notificationsEnabled) {
             _notifications.show(
                2,
                'Check out these CS Jobs!', // Notification titles
                'New jobs are waiting for you!',
                const NotificationDetails( //Channel Specifications
                    android: AndroidNotificationDetails( 
                        'jobs_channel',
                        'Job Notifications',
                        importance: Importance.max,
                        priority: Priority.high,
                    ),
                ),
            );
        }
    });
}

static void setNotificationsEnabled(bool value) { // Method to enable/disable notifications and start/stop the timer accordingly
    notificationsEnabled = value;
    if (!value) {
        _timer?.cancel();
    } else {
        startRepeatingNotification();
    }
}

  //Firebase Cloud Messaging Notifications
  static bool notificationsEnabled = true; // Default to true, can be updated based on user settings



  static Future<void> initializeFCM(bool enabled) async {
    notificationsEnabled = enabled;
    final messaging = FirebaseMessaging.instance;

    await messaging.requestPermission();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {// Listen for incoming messages while the app is in the foreground
      if (notificationsEnabled) {  
        _notifications.show(
          0,
          message.notification?.title,
          message.notification?.body,
          const NotificationDetails(
            android: AndroidNotificationDetails(
              'admin_channel',
              'Admin Notifications',
              importance: Importance.max,
              priority: Priority.high,
            ),
          ),
        );
      }
    });
  }
}
