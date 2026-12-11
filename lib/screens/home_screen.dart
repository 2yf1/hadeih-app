import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/theme_controller.dart';
import '../theme/app_theme.dart';
import 'prayers_screen.dart';
import 'azkar_screen.dart';
import 'quran_screen.dart';
import 'personal_azkar_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    // تحديث القائمة حسب اللغة
    _screens = const [
      PrayersScreen(),
      AzkarsScreen(),
      QuranScreen(),
      PersonalAzkarScreen(),
      SettingsScreen(),
    ];

    final tabLabels = themeController.isArabic
        ? ['الصلاة', 'الأذكار', 'القرآن', 'أذكار شخصية', 'الإعدادات']
        : ['Prayers', 'Azkar', 'Quran', 'Personal Azkar', 'Settings'];

    final tabIcons = const [
      Icon(Icons.access_time),
      Icon(Icons.auto_stories),
      Icon(Icons.menu_book),
      Icon(Icons.person),
      Icon(Icons.settings),
    ];

    Color bgColor = themeController.isDarkMode
        ? AppTheme.darkBackground
        : AppTheme.lightBackground;

    Color barColor = themeController.isDarkMode
        ? AppTheme.darkCard
        : AppTheme.lightCard;

    Color selectedColor = themeController.isDarkMode
        ? AppTheme.darkPrimary
        : AppTheme.lightPrimary;

    Color unselectedColor = themeController.isDarkMode
        ? AppTheme.darkTextSecondary
        : AppTheme.lightTextSecondary;

    return Directionality(
      textDirection:
      themeController.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bgColor,
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          backgroundColor: barColor,
          selectedItemColor: themeController.isDarkMode
              ? AppTheme.darkIcon
              : AppTheme.lightIcon, // لون الأيقونة المختارة حسب الثيم
          unselectedItemColor: unselectedColor, // اللون الغير مختار حسب الثيم
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: List.generate(5, (index) {
            return BottomNavigationBarItem(
              icon: Icon(
                tabIcons[index].icon,
                // لا نحتاج هنا تحديد اللون لأنه BottomNavigationBar يتحكم فيه selectedItemColor
              ),
              label: tabLabels[index],
            );
          }),
        ),
      ),
    );
  }
}