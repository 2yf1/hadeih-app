import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'screens/splash_screen.dart';
import 'helpers/notifications_helper.dart'; // استدعاء ملف الإشعارات

// ------------------ تهيئة إشعارات الجهاز ------------------
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ------------------ تهيئة Timezone ------------------
  tz.initializeTimeZones();
  final String timeZoneName = await tz.local.name;
  tz.setLocalLocation(tz.getLocation(timeZoneName));

  // ------------------ تهيئة الإشعارات ------------------
  await initNotifications(); // دالة موجودة في notifications_helper.dart

  // ------------------ تشغيل التطبيق مع ThemeController ------------------
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dini',

      // ------------------ الثيمات ------------------
      theme: AppTheme.lightTheme(
          themeController.fontSize, themeController.fontWeight),
      darkTheme: AppTheme.darkTheme(
          themeController.fontSize, themeController.fontWeight),
      themeMode: themeController.isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // ------------------ دعم اللغات والاتجاه ------------------
      locale: themeController.isArabic ? const Locale('ar') : const Locale('en'),
      supportedLocales: const [
        Locale('ar'), // العربية
        Locale('en'), // الإنجليزية
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // ------------------ الصفحة الرئيسية ------------------
      home: Directionality(
        textDirection:
        themeController.isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: const SplashScreen(),
      ),
    );
  }
}