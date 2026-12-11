import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_controller.dart';
import '../theme/app_theme.dart';

class QuranDetailsScreen extends StatelessWidget {
  final String surahName;
  final List<String> ayahs;

  const QuranDetailsScreen({
    super.key,
    required this.surahName,
    required this.ayahs,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    Color bgColor = themeController.isDarkMode
        ? AppTheme.darkBackground
        : AppTheme.lightBackground;

    Color textColor = themeController.isDarkMode
        ? AppTheme.darkTextPrimary
        : AppTheme.lightTextPrimary;

    return Directionality(
      textDirection:
      themeController.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          title: Text(surahName),
          backgroundColor: themeController.isDarkMode
              ? AppTheme.darkPrimary
              : AppTheme.lightPrimary,
          centerTitle: true,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: ayahs.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                ayahs[index],
                textAlign: TextAlign.center, // ✅ يجعل النص دائمًا في المنتصف
                textDirection: themeController.isArabic
                    ? TextDirection.rtl
                    : TextDirection.ltr, // ✅ يحافظ على اتجاه النص الصحيح
                style: TextStyle(
                  fontSize: themeController.quranFontSize,
                  fontWeight: themeController.quranFontWeight,
                  color: textColor,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}