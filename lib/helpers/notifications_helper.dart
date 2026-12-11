import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import '../main.dart'; // لاستدعاء flutterLocalNotificationsPlugin

// ------------------ تهيئة الإشعارات ------------------
Future<void> initNotifications() async {
  // إعدادات أندرويد
  const AndroidInitializationSettings androidSettings =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  final InitializationSettings initSettings =
  InitializationSettings(android: androidSettings);

  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: (details) {
      // هنا يمكنك إضافة وظيفة عند الضغط على الإشعار
      print("تم الضغط على الإشعار: ${details.payload}");
    },
  );

  // إنشاء قناة صوتية للإشعارات
  const AndroidNotificationChannel azanChannel = AndroidNotificationChannel(
    'azan_channel', // معرف القناة
    'إشعارات الأذان', // الاسم الظاهر للمستخدم
    description: 'تستخدم لإشعارات أوقات الصلاة',
    importance: Importance.max,
    sound: RawResourceAndroidNotificationSound('azan'), // ملف صوت الأذان في res/raw/azan.mp3
  );

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(azanChannel);
}

// ------------------ إرسال إشعار فوري للتجربة ------------------
Future<void> showNotification({
  required String title,
  required String body,
}) async {
  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'azan_channel', // معرف القناة
    'إشعارات الأذان',
    channelDescription: 'تستخدم لإشعارات أوقات الصلاة',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
  );

  const NotificationDetails platformDetails =
  NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.show(
    0, // معرف الإشعار
    title,
    body,
    platformDetails,
    payload: 'Test Payload',
  );
}

// ------------------ جدولة إشعار في وقت محدد ------------------
Future<void> scheduleNotification({
  required int id,
  required String title,
  required String body,
  required DateTime scheduledDateTime,
}) async {
  await flutterLocalNotificationsPlugin.zonedSchedule(
    id,
    title,
    body,
    tz.TZDateTime.from(scheduledDateTime, tz.local),
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'azan_channel',
        'إشعارات الأذان',
        channelDescription: 'تستخدم لإشعارات أوقات الصلاة',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
      ),
    ),
    androidAllowWhileIdle: true,
    uiLocalNotificationDateInterpretation:
    UILocalNotificationDateInterpretation.absoluteTime,
  );
}