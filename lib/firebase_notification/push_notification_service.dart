import 'dart:developer';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:my_college/firebase_notification/local_notification_services.dart';


class PushNotificationsService {
  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  static Future init() async {
    await messaging.requestPermission();
    String? token = await messaging.getToken();
    log(token ?? 'null');

    //background
    FirebaseMessaging.onBackgroundMessage(handlebackgroundMessage);

    //forground message
    handlebackfoorgroundMessage();
  }

  static Future<void> handlebackgroundMessage(RemoteMessage message) async {
    await Firebase.initializeApp();
    //طباعة معلومات الرسالة 
    log(message.notification?.title ?? "no title");
    log(message.notification?.body ?? "no thinggg");
  }

  static void handlebackfoorgroundMessage() {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    // if (Get.context != null) {
    //   // التطبيق مفتوح: إشعار داخل التطبيق فقط
      showInAppNotification(
        message.notification?.title ?? 'إشعار',
        message.notification?.body ?? '',
      );
    // } else {
      // التطبيق في الخلفية أو لا يوجد سياق: إشعار نظام
      //LocalNotificationService.showBasicNotification(message);
    //}
   });
}

}
