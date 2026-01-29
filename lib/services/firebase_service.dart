// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import '../firebase_options.dart';
//
// class FirebaseService {
//   static Future<void> init() async {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//
//     FirebaseMessaging.onBackgroundMessage(
//       _firebaseMessagingBackgroundHandler,
//     );
//   }
//
//   static Future<String?> getToken() async {
//     return FirebaseMessaging.instance.getToken();
//   }
// }
//
// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(
//     RemoteMessage message) async {
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//
//   print('🔥 FCM background message: ${message.messageId}');
// }
