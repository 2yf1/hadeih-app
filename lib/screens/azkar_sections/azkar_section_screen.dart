import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/theme_controller.dart';
import '../../theme/app_theme.dart';

class AzkarSectionScreen extends StatelessWidget {
  final String sectionNameAr;
  final String sectionNameEn;
  final List<String> azkars;

  const AzkarSectionScreen({
    super.key,
    required this.sectionNameAr,
    required this.sectionNameEn,
    required this.azkars,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);
    bool isDark = themeController.isDarkMode;
    bool isArabic = themeController.isArabic;

    Color bgColor = isDark ? AppTheme.darkBackground : AppTheme.lightBackground;
    Color textColor = isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary;
    Color cardColor = isDark ? AppTheme.darkCard : AppTheme.lightCard;
    Color sectionColor = isDark ? AppTheme.darkSection : AppTheme.lightSection;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          title: Text(isArabic ? sectionNameAr : sectionNameEn),
          backgroundColor: isDark ? AppTheme.darkPrimary : AppTheme.lightPrimary,
          centerTitle: true,
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: azkars.length,
          itemBuilder: (context, index) {
            return Card(
              color: sectionColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  azkars[index],
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
