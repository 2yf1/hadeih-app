import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io' show Platform;
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import '../theme/theme_controller.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    TextStyle sectionTitleStyle() => TextStyle(
      fontSize: themeController.fontSize + 2,
      fontWeight: FontWeight.bold,
      color: themeController.isDarkMode
          ? AppTheme.darkTextPrimary
          : AppTheme.lightTextPrimary,
    );

    TextStyle optionTextStyle() => TextStyle(
      fontSize: themeController.fontSize,
      fontWeight: themeController.fontWeight,
      color: themeController.isDarkMode
          ? AppTheme.darkTextPrimary
          : AppTheme.lightTextPrimary,
    );

    Color cardColor = themeController.isDarkMode
        ? AppTheme.darkCard
        : AppTheme.lightCard;

    Color scaffoldBg = themeController.isDarkMode
        ? AppTheme.darkBackground
        : AppTheme.lightBackground;

    Color iconColor = themeController.isDarkMode
        ? AppTheme.darkIcon
        : AppTheme.lightIcon;

    return Directionality(
        textDirection:
        themeController.isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
        backgroundColor: scaffoldBg,
        appBar: AppBar(
        title: Text(
        themeController.isArabic ? "الإعدادات" : "Settings",
        style: TextStyle(color: AppTheme.lightTextPrimary),
    ),
    backgroundColor:
    themeController.isDarkMode ? AppTheme.darkPrimary : AppTheme.lightPrimary,
    centerTitle: true,
    ),
    body: ListView(
    padding: const EdgeInsets.all(16),
    children: [
    //------------------ الإعدادات العامة ------------------
    Card(
    color: cardColor,
    elevation: 2,
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(
    themeController.isArabic ? "الإعدادات العامة" : "General Settings",
    style: sectionTitleStyle(),
    ),
    const SizedBox(height: 10),

    // اللغة
    ListTile(
    leading: Icon(Icons.language, color: iconColor),
    title: Text(
    themeController.isArabic ? "اللغة" : "Language",
    style: optionTextStyle()),
    trailing: DropdownButton<String>(
    value: themeController.isArabic ? 'ar' : 'en',
    items: const [
    DropdownMenuItem(value: 'ar', child: Text("العربية")),
    DropdownMenuItem(value: 'en', child: Text("English")),
    ],
    onChanged: (val) {
    if (val != null) themeController.setLanguage(val == 'ar');
    },
    ),
    ),

    // الوضع الليلي
    ListTile(
    leading: Icon(Icons.dark_mode, color: iconColor),
    title: Text(themeController.isArabic ? "الوضع الليلي" : "Dark Mode",
    style: optionTextStyle()),
    trailing: Switch(
    value: themeController.isDarkMode,
    onChanged: (val) => themeController.toggleTheme(),
    ),
    ),

    // حجم الخط
    ListTile(
    leading: Icon(Icons.format_size, color: iconColor),
    title: Text(
    themeController.isArabic ? "حجم الخط" : "Font Size",
    style: optionTextStyle()),
    trailing: DropdownButton<double>(
    value: themeController.fontSize,
    items: [14, 16, 18, 20, 22, 24]
        .map((size) => DropdownMenuItem(
    value: size.toDouble(),
    child: Text(size.toString()),
    ))
        .toList(),
    onChanged: (val) {
    if (val != null) themeController.changeFontSize(val);
    },
    ),
    ),

    // وزن الخط
    ListTile(
    leading: Icon(Icons.format_bold, color: iconColor),
    title: Text(
    themeController.isArabic ? "وزن الخط" : "Font Weight",
    style: optionTextStyle()),
    trailing: DropdownButton<FontWeight>(
    value: themeController.fontWeight,
    items: const [
    DropdownMenuItem(
    value: FontWeight.normal,
    child: Text("رفيع / Normal")),
    DropdownMenuItem(
    value: FontWeight.bold,
    child: Text("عريض / Bold")),
    ],
    onChanged: (val) {
    if (val != null) themeController.changeFontWeight(val);
    },
    ),
    ),

    // إزالة الأذكار المنتهية
    ListTile(
    leading: Icon(Icons.delete, color: iconColor),
    title: Text(
    themeController.isArabic
    ? "إزالة الأذكار المنتهية"
        : "Remove completed Azkar",
    style: optionTextStyle()),
    trailing: IconButton(
    icon: Icon(Icons.check, color: iconColor),
    onPressed: () {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Text(themeController.isArabic
    ? "تم إزالة الأذكار المنتهية"
        : "Completed Azkar removed")));
    },
    ),
    ),
    ],
    ),
    ),
    ),

    //------------------ إعدادات القرآن ------------------
    Card(
    color: cardColor,
    elevation: 2,
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(themeController.isArabic ? "إعدادات القرآن" : "Quran Settings",
    style: sectionTitleStyle()),
    const SizedBox(height: 10),

    // حجم الخط
    ListTile(
    leading: Icon(Icons.format_size, color: iconColor),
    title: Text(themeController.isArabic ? "حجم الخط" : "Font Size",
    style: optionTextStyle()),
    trailing: DropdownButton<double>(
    value: themeController.quranFontSize,
    items: [14, 16, 18, 20, 22, 24]
        .map((size) => DropdownMenuItem(
    value: size.toDouble(),
    child: Text(size.toString()),
    ))
        .toList(),
    onChanged: (val) {
    if (val != null) themeController.changeQuranFontSize(val);
    },
    ),
    ),

    // وزن الخط
    ListTile(
    leading: Icon(Icons.format_bold, color: iconColor),
    title: Text(themeController.isArabic ? "وزن الخط" : "Font Weight",
    style: optionTextStyle()),
    trailing: DropdownButton<FontWeight>(
    value: themeController.quranFontWeight,
    items: const [
    DropdownMenuItem(
    value: FontWeight.normal,
    child: Text("رفيع / Normal")),
    DropdownMenuItem(
    value: FontWeight.bold,
    child: Text("عريض / Bold")),
    ],
    onChanged: (val) {
    if (val != null) themeController.changeQuranFontWeight(val);
    },
    ),
    ),
    ],
    ),
    ),
    ),

    //------------------ إعدادات الأذان ------------------
    Card(
    color: cardColor,
    elevation: 2,
    margin: const EdgeInsets.symmetric(vertical: 8),
    child: Padding(
    padding: const EdgeInsets.all(12),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Text(themeController.isArabic ? "إعدادات الأذان" : "Azan Settings",
    style: sectionTitleStyle()),
    const SizedBox(height: 10),

    // المذهب
    ListTile(
    leading: Icon(Icons.school, color: iconColor),
    title: Text(themeController.isArabic ? "المذهب" : "School",
    style: optionTextStyle()),
    trailing: DropdownButton<String>(
    value: themeController.azanSchool,
    items: const [
    DropdownMenuItem(value: 'shafi', child: Text("شافعي / Shafi")),
    DropdownMenuItem(value: 'hanafi', child: Text("حنفي / Hanafi")),
    ],
    onChanged: (val) {
    if (val != null) themeController.changeAzanSchool(val);
    },
    ),
    ),

    // طريقة الحساب
    ListTile(
    leading: Icon(Icons.calculate, color: iconColor),
    title: Text(themeController.isArabic ? "طريقة الحساب" : "Calculation",
    style: optionTextStyle()),
    trailing: DropdownButton<String>(
    value: themeController.azanCalculation,
    items: const [
    DropdownMenuItem(value: 'auto', child: Text("تلقائي / Auto")),
    DropdownMenuItem(value: 'manual', child: Text("أخرى / Manual")),
    ],
    onChanged: (val) {
    if (val != null) themeController.changeAzanCalculation(val);
    },
    ),
    ),

    // التوقيت الصيفي
    ListTile(
    leading: Icon(Icons.wb_sunny, color: iconColor),
    title: Text(themeController.isArabic ? "التوقيت الصيفي" : "Daylight Saving",
    style: optionTextStyle()),
    trailing: Switch(
    value: themeController.isSummerTime,
    onChanged: (val) => themeController.toggleSummerTime(),
    ),
    ),
// المدينة + تحديد تلقائي عبر الإنترنت
      // المدينة
      ListTile(
        leading: Icon(Icons.location_city, color: iconColor),
        title: Text(themeController.isArabic ? "المدينة" : "City",
            style: optionTextStyle()),
        trailing: DropdownButton<String>(
          value: themeController.city,
          items: [
            DropdownMenuItem(value: 'Sanaa', child: Text("Yemen, Sanaa")),
            DropdownMenuItem(value: 'Aden', child: Text("Yemen, Aden")),
            if (!['Sanaa', 'Aden'].contains(themeController.city))
              DropdownMenuItem(
                value: themeController.city,
                child: Text(themeController.city),
              ),
          ],
          onChanged: (val) {
            if (val != null) themeController.changeCity(val);
          },
        ),
      ),

// استخدم الإنترنت لتحديد الموقع التلقائي
      ListTile(
        leading: Icon(Icons.wifi, color: iconColor),
        title: Text(
          themeController.isArabic
              ? "استخدم الإنترنت لاكتشاف الموقع"
              : "Use Internet to detect location",
          style: optionTextStyle(),
        ),
        trailing: Switch(
          value: themeController.useInternet,
          onChanged: (val) async {
            themeController.toggleUseInternet();

            if (Platform.isAndroid) { // ✅ يعمل فقط على Android
              if (val) {
                try {
                  final location = loc.Location();

                  bool serviceEnabled = await location.serviceEnabled();
                  if (!serviceEnabled) {
                    serviceEnabled = await location.requestService();
                    if (!serviceEnabled) {
                      Get.snackbar("تنبيه", "خدمة تحديد الموقع غير مفعلة");
                      return;
                    }
                  }

                  loc.PermissionStatus permissionStatus = await location.hasPermission();

                  if (permissionStatus == loc.PermissionStatus.denied) {
                    permissionStatus = await location.requestPermission();
                    if (permissionStatus != loc.PermissionStatus.granted) {
                      Get.snackbar("تنبيه", "تم رفض إذن الوصول للموقع");
                      return;
                    }
                  } else if (permissionStatus == loc.PermissionStatus.deniedForever) {
                    Get.snackbar("تنبيه", "يرجى تفعيل إذن الموقع من إعدادات الهاتف");
                    return;
                  }

                  final locationData = await location.getLocation();
                  final placemarks = await placemarkFromCoordinates(
                      locationData.latitude!, locationData.longitude!);
                  final cityName = placemarks.first.locality ??
                      placemarks.first.administrativeArea ??
                      "Unknown";

                  // تحديث البيانات في ThemeController
                  themeController.updateUserLocation(
                      locationData.latitude ?? 0.0,
                      locationData.longitude ?? 0.0);
                  themeController.changeCity(cityName);

                  Get.snackbar("نجاح", "تم تحديد موقعك: $cityName");
                } catch (e) {
                  Get.snackbar("خطأ", "حدث خطأ أثناء تحديد الموقع: $e");
                }
              } else {
                Get.snackbar("تنبيه", "تم إيقاف تحديد الموقع التلقائي");
              }
            } else {
              Get.snackbar("تنبيه", "ميزة تحديد الموقع مدعومة فقط على Android");
            }
          },
        ),
      ),
    ],
    ),
    ),
    ),

      //------------------ الإشعارات ------------------
      Card(
        color: cardColor,
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                themeController.isArabic ? "الإشعارات" : "Notifications",
                style: sectionTitleStyle(),
              ),
              const SizedBox(height: 10),

              // إشعارات الأذان
              ListTile(
                leading: Icon(Icons.notifications_active, color: iconColor),
                title: Text(
                  themeController.isArabic ? "إشعارات الأذان" : "Azan Notifications",
                  style: optionTextStyle(),
                ),
                trailing: Switch(
                  value: themeController.azanNotification,
                  onChanged: (val) => themeController.toggleAzanNotification(),
                ),
              ),

              // إشعارات الأذكار
              ListTile(
                leading: Icon(Icons.auto_stories, color: iconColor),
                title: Text(
                  themeController.isArabic ? "إشعارات الأذكار" : "Azkar Notifications",
                  style: optionTextStyle(),
                ),
                trailing: Switch(
                  value: themeController.azkarNotification,
                  onChanged: (val) => themeController.toggleAzkarNotification(),
                ),
              ),

              // صوت الأذان
              ListTile(
                leading: Icon(Icons.volume_up, color: iconColor),
                title: Text(
                  themeController.isArabic ? "صوت الأذان" : "Azan Sound",
                  style: optionTextStyle(),
                ),
                trailing: Switch(
                  value: themeController.azanSound,
                  onChanged: (val) => themeController.toggleAzanSound(),
                ),
              ),
            ],
          ),
        ),
      ),
    ],
    ),
        ),
    );
  }
}