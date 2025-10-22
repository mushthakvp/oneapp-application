// // ignore_for_file: depend_on_referenced_packages

// import 'dart:async';
// import 'dart:developer';

// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:rxdart/subjects.dart';

// import '../../../const/app_pref.dart';

// class BackgroundNt {
//   static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//   static final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
//   static final BehaviorSubject<String?> selectNotificationSubject = BehaviorSubject<String?>();
//   static final BehaviorSubject<String> onClickNotification = BehaviorSubject<String>();

//   static bool _initialized = false;

//   // Initialize Flutter local notifications and set up channels
//   static Future<void> init() async {
//     await _initializeLocalNotifications();
//     await _createNotificationChannels();
//     await firebaseInit();
//   }

//   // Handle notification tap action
//   static void onNotificationTap(NotificationResponse notificationResponse) {
//     onClickNotification.add(notificationResponse.payload!);
//   }

//   // Configure platform-specific notification initialization
//   static Future<void> _initializeLocalNotifications() async {
//     const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const iosSettings = DarwinInitializationSettings(
//       requestAlertPermission: true,
//       requestBadgePermission: true,
//       requestSoundPermission: true,
//       // onDidReceiveLocalNotification: (int id, String? title, String? body, String? payload) async {},
//     );

//     const initializationSettings = InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings,
//     );

//     await flutterLocalNotificationsPlugin.initialize(
//       initializationSettings,
//       onDidReceiveNotificationResponse: onNotificationTap,
//     );
//   }

//   // Create Android notification channels
//   static Future<void> _createNotificationChannels() async {
//     const channel = AndroidNotificationChannel(
//       'default_channel',
//       'Basic Notifications',
//       description: 'This channel is used for basic notifications',
//       importance: Importance.max,
//       sound: RawResourceAndroidNotificationSound('sound'),
//     );

//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//   }

//   // Show a notification with the default sound
//   static Future<void> defaultSound(RemoteMessage message) async {
//     final details = _createNotificationDetails();
//     await flutterLocalNotificationsPlugin.show(
//       0,
//       message.notification?.title ?? "",
//       message.notification?.body ?? "",
//       details,
//       payload: message.data["payload"] ?? "defaultPayload",
//     );
//   }

//   // Helper to create notification details for both platforms
//   static NotificationDetails _createNotificationDetails() {
//     const androidDetails = AndroidNotificationDetails(
//       'default_channel',
//       'Basic Notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//       sound: RawResourceAndroidNotificationSound('sound'),
//     );
//     const iosDetails = DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//       sound: 'sound.aiff',
//     );
//     return const NotificationDetails(android: androidDetails, iOS: iosDetails);
//   }

//   // Retrieve FCM token and store it securely
//   static Future<String?> getToken() async {
//     // String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
//     // print("apnsToken $apnsToken");
//     try {
//       String? token = await _firebaseMessaging.getToken();
//       log("token $token");
//       AppPref.fcmToken = token ?? "empty";
//       return token;
//     } catch (e) {
//       log("error $e");
//       return "error";
//     }
//   }

//   // Initialize Firebase messaging and handle permission requests
//   static Future<void> firebaseInit() async {
//     if (_initialized) {
//       return;
//     }
//     _initialized = true;

//     await _firebaseMessaging.requestPermission(
//       alert: true,
//       announcement: true,
//       badge: true,
//       carPlay: true,
//       criticalAlert: true,
//       provisional: true,
//       sound: true,
//     );

//     await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     _setupFirebaseListeners();

//     RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();
//     if (initialMessage != null) {}
//   }

//   // Set up listeners for Firebase messaging events
//   static void _setupFirebaseListeners() {
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       if (message.notification != null && message.notification?.android?.channelId == null) {
//         defaultSound(message);
//       }
//     });

//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {});
//   }

//   // Handle notification sound logic based on the message
//   static void soundHandler(RemoteMessage message) async {
//     if (message.notification?.android?.channelId == null) {
//       onTapNotification();
//     } else {
//       await defaultSound(message);
//     }
//   }

//   // Cancel all notifications
//   static Future<void> onTapNotification() async {
//     await flutterLocalNotificationsPlugin.cancelAll();
//   }
// }
