import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_controller.dart';
import '../theme/app_theme.dart';
import '../repositories/quran_repository.dart';
import 'quran_details_screen.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({super.key});

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  List<dynamic> surahs = [];

  @override
  void initState() {
    super.initState();
    loadSurahs();
  }

  void loadSurahs() async {
    final data = await QuranRepository.loadQuran();
    setState(() {
      surahs = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    Color bgColor = themeController.isDarkMode
        ? AppTheme.darkBackground
        : AppTheme.lightBackground;

    Color cardColor = themeController.isDarkMode
        ? AppTheme.darkCard
        : AppTheme.lightCard;

    Color textColor = themeController.isDarkMode
        ? AppTheme.darkTextPrimary
        : AppTheme.lightTextPrimary;

    return Directionality(
      textDirection: themeController.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          title: Text(themeController.isArabic ? "القرآن" : "Quran"),
          backgroundColor: themeController.isDarkMode
              ? AppTheme.darkPrimary
              : AppTheme.lightPrimary,
          centerTitle: true,
        ),
        body: surahs.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
          itemCount: surahs.length,
          itemBuilder: (context, index) {
            final surah = surahs[index];
            final name = themeController.isArabic
                ? surah['name_ar']
                : surah['name_en'];

            return Card(
              color: cardColor,
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              child: ListTile(
                title: Text(
                  name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => QuranDetailsScreen(
                        surahName: name,
                        ayahs: List<String>.from(surah['verses']),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}