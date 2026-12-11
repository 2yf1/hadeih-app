import 'package:flutter/material.dart';

class ThemeController with ChangeNotifier {
  // -------------------- الوضع الليلي --------------------
  bool _isDarkMode = false;
  double fontSize = 16;
  FontWeight fontWeight = FontWeight.normal;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  ThemeMode get currentTheme => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void changeFontSize(double size) {
    fontSize = size;
    notifyListeners();
  }

  void changeFontWeight(FontWeight weight) {
    fontWeight = weight;
    notifyListeners();
  }

  // -------------------- اللغة --------------------
  bool isArabic = true;

  void setLanguage(bool arabic) {
    isArabic = arabic;
    notifyListeners();
  }

  // -------------------- القرآن --------------------
  double quranFontSize = 16;
  FontWeight quranFontWeight = FontWeight.normal;

  void changeQuranFontSize(double size) {
    quranFontSize = size;
    notifyListeners();
  }

  void changeQuranFontWeight(FontWeight weight) {
    quranFontWeight = weight;
    notifyListeners();
  }

  // -------------------- الأذان --------------------
  String azanSchool = 'shafi';
  String azanCalculation = 'auto'; // 'auto' أو 'manual'
  bool isSummerTime = false;
  String city = 'Sanaa';
  bool useInternet = true;

  void changeAzanSchool(String val) {
    azanSchool = val;
    notifyListeners();
  }

  void changeAzanCalculation(String val) {
    azanCalculation = val;
    notifyListeners();
  }

  void toggleSummerTime() {
    isSummerTime = !isSummerTime;
    notifyListeners();
  }

  void changeCity(String val) {
    city = val;
    notifyListeners();
  }

  void toggleUseInternet() {
    useInternet = !useInternet;
    notifyListeners();
  }

  // -------------------- الموقع الجغرافي --------------------
  double? userLatitude;
  double? userLongitude;

  double get latitude => userLatitude ?? 15.3694; // صنعاء افتراضي
  double get longitude => userLongitude ?? 44.1910;

  void updateUserLocation(double latitude, double longitude) {
    userLatitude = latitude;
    userLongitude = longitude;
    print("📍 تم تحديث موقع المستخدم: $latitude , $longitude");
    notifyListeners();
  }

  // -------------------- الإشعارات --------------------
  bool azanNotification = true; // إشعارات الأذان
  bool azkarNotification = true; // إشعارات الأذكار
  bool azanSound = true; // تشغيل صوت الأذان

  void toggleAzanNotification() {
    azanNotification = !azanNotification;
    notifyListeners();
  }

  void toggleAzkarNotification() {
    azkarNotification = !azkarNotification;
    notifyListeners();
  }

  void toggleAzanSound() {
    azanSound = !azanSound;
    notifyListeners();
  }
}