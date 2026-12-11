import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_controller.dart';
import '../theme/app_theme.dart';
import 'azkar_sections/azkar_section_screen.dart';
import 'azkar_sections/data.dart';

class AzkarsScreen extends StatefulWidget {
  const AzkarsScreen({super.key});

  @override
  State<AzkarsScreen> createState() => _AzkarsScreenState();
}

class _AzkarsScreenState extends State<AzkarsScreen> {
  final TextEditingController searchController = TextEditingController();

  // بطاقات الأذكار العشوائية
  final List<String> randomAzkarsArabic = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
    "استغفر الله"
  ];
  final List<String> randomAzkarsEnglish = [
    "Subhan Allah",
    "Alhamdulillah",
    "Allahu Akbar",
    "La ilaha illallah",
    "Astaghfirullah"
  ];

  int currentIndex = 0;
  late Timer timer;
  late PageController pageController;

  final List<Map<String, dynamic>> azkarSections = [
    {"name_ar": "أذكار الصباح", "name_en": "Morning Azkar", "icon": Icons.wb_sunny},
    {"name_ar": "أذكار المساء", "name_en": "Evening Azkar", "icon": Icons.nights_stay},
    {"name_ar": "أذكار الاستيقاظ", "name_en": "Wake Up Azkar", "icon": Icons.access_alarm},
    {"name_ar": "أذكار النوم", "name_en": "Sleep Azkar", "icon": Icons.bedtime},
    {"name_ar": "أذكار الوضوء", "name_en": "Ablution Azkar", "icon": Icons.water_drop},
    {"name_ar": "أذكار بعد الصلاة", "name_en": "After Prayer Azkar", "icon": Icons.co_present},
    {"name_ar": "أذكار المسجد", "name_en": "Mosque Azkar", "icon": Icons.mosque},
    {"name_ar": "أذكار المنزل", "name_en": "Home Azkar", "icon": Icons.home},
    {"name_ar": "أذكار الحج", "name_en": "Hajj Azkar", "icon": Icons.airplane_ticket},
    {"name_ar": "أذكار العمرة", "name_en": "Umrah Azkar", "icon": Icons.flight_takeoff},
    {"name_ar": "أذكار الطعام", "name_en": "Food Azkar", "icon": Icons.restaurant},
    {"name_ar": "أذكار الخلاء", "name_en": "Bathroom Azkar", "icon": Icons.bathroom},
  ];


  @override
  void initState() {
    super.initState();
    pageController = PageController(viewportFraction: 0.8);
    timer = Timer.periodic(const Duration(seconds: 10), (_) {
      if (pageController.hasClients) {
        currentIndex = (currentIndex + 1) % randomAzkarsArabic.length;
        pageController.animateToPage(
          currentIndex,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);
    bool isDark = themeController.isDarkMode;
    bool isArabic = themeController.isArabic;

    Color bgColor = isDark ? AppTheme.darkBackground : AppTheme.lightBackground;
    Color textColor = isDark ? AppTheme.darkTextPrimary : AppTheme.lightTextPrimary;
    Color cardColor = isDark ? AppTheme.darkCard : AppTheme.lightCard;
    Color sectionColor = isDark ? AppTheme.darkSection : AppTheme.lightSection;
    Color iconColor = isDark ? AppTheme.darkIcon : AppTheme.lightIcon;

    // تصفية الأقسام حسب البحث
    List<Map<String, dynamic>> filteredSections = azkarSections
        .where((section) => (isArabic ? section["name_ar"] : section["name_en"])
        .toLowerCase()
        .contains(searchController.text.toLowerCase()))
        .toList();

    final azkarList = isArabic ? randomAzkarsArabic : randomAzkarsEnglish;

    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          title: Text(isArabic ? "الأذكار" : "Azkar"),
          backgroundColor: isDark ? AppTheme.darkPrimary : AppTheme.lightPrimary,
          centerTitle: true,
        ),
        body: Column(
          children: [
            // حقل البحث مثبت في الأعلى
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                controller: searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: textColor),
                  hintText: isArabic ? "ابحث عن ذكر ..." : "Search Azkar ...",
                  filled: true,
                  fillColor: isDark ? Colors.grey[900] : Colors.grey[400],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: TextStyle(color: textColor),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  children: [
                    // بطاقات الأذكار العشوائية
                    SizedBox(
                      height: 160,
                      child: PageView.builder(
                        controller: pageController,
                        scrollDirection: Axis.horizontal,
                        reverse: isArabic,
                        itemCount: azkarList.length,
                        onPageChanged: (index) {
                          setState(() => currentIndex = index);
                        },
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Card(
                              color: sectionColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              elevation: 4,
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text(
                                    azkarList[index],
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    // نقاط المؤشر
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(azkarList.length, (index) {
                        return Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == index
                                ? textColor
                                : textColor.withOpacity(0.3),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    // شبكة الأقسام العمودية
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredSections.length,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 3 / 2,
                      ),
                      itemBuilder: (context, index) {
                        var section = filteredSections[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AzkarSectionScreen(
                                  sectionNameAr: section["name_ar"],
                                  sectionNameEn: section["name_en"],
                                  azkars: azkarsData[section["name_ar"]] ?? [],
                                ),
                              ),
                            );
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            color: cardColor,
                            elevation: 4,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(section["icon"], size: 40, color: iconColor),
                                const SizedBox(height: 8),
                                Text(
                                  isArabic
                                      ? section["name_ar"]
                                      : section["name_en"],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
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
