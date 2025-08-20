import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';
import '../auth/profile_screen.dart';
import '../services/services_screen.dart';
import '../services_list/services_list_screen.dart';
import '../tasks/tasks_screen.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = LocalizationHelper.isDarkMode(context);
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();

    return Scaffold(
      backgroundColor:
          isDarkMode ? appColors.getBackgroundColor(isDarkMode) : whiteColor,
      body: SafeArea(
        child: Column(
          children: [
            // Content based on selected tab
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: [
                  const ServicesScreen(),
                  const ServicesListScreen(),
                  const TasksScreen(),
                  const ProfileScreen(),
                ],
              ),
            ),

            // Bottom Navigation Bar
            _buildBottomNavigationBar(context, isDarkMode, isArabic, appColors),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context, bool isDarkMode,
      bool isArabic, AppColors appColors) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: appColors.getCardColor(isDarkMode),
        border: Border(
          top: BorderSide(
            color: appColors.getBorderColor(isDarkMode),
            width: 0.5,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        textDirection: LocalizationHelper.getTextDirection(context),
        children: [
          // Services Tab (الخدمات)
          Expanded(
            child: _buildNavigationTab(
              context: context,
              icon: SvgPicture.asset(
                'assets/imgs/home.svg',
                width: 20,
                height: 20,
                color: _selectedIndex == 0
                    ? appColors.getPrimaryColor(isDarkMode)
                    : appColors.getIconColor(isDarkMode),
              ),
              isActive: _selectedIndex == 0,
              isDarkMode: isDarkMode,
              appColors: appColors,
              onTap: () => setState(() => _selectedIndex = 0),
            ),
          ),
          // Tasks Tab (المهام)
          Expanded(
            child: _buildNavigationTab(
              context: context,
              icon: SvgPicture.asset(
                'assets/imgs/checkup-list.svg',
                width: 24,
                height: 24,
                color: _selectedIndex == 2
                    ? appColors.getPrimaryColor(isDarkMode)
                    : appColors.getIconColor(isDarkMode),
              ),
              isActive: _selectedIndex == 2,
              isDarkMode: isDarkMode,
              appColors: appColors,
              onTap: () => setState(() => _selectedIndex = 2),
            ),
          ),
          // Service List Tab (قائمة الخدمات)
          Expanded(
            child: _buildNavigationTab(
              context: context,
              icon: SvgPicture.asset(
                'assets/imgs/subtask.svg',
                width: 24,
                height: 24,
                color: _selectedIndex == 1
                    ? appColors.getPrimaryColor(isDarkMode)
                    : appColors.getIconColor(isDarkMode),
              ),
              isActive: _selectedIndex == 1,
              isDarkMode: isDarkMode,
              appColors: appColors,
              onTap: () => setState(() => _selectedIndex = 1),
            ),
          ),
          // Profile Tab (البروفايل)
          Expanded(
            child: _buildNavigationTab(
              context: context,
              icon: CircleAvatar(
                radius: 12,
                backgroundColor: _selectedIndex == 3
                    ? appColors.getPrimaryColor(isDarkMode)
                    : appColors.getIconColor(isDarkMode),
                child: ClipOval(
                  child: Image.asset(
                    'assets/imgs/avatar.png',
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              isActive: _selectedIndex == 3,
              isDarkMode: isDarkMode,
              appColors: appColors,
              onTap: () => setState(() => _selectedIndex = 3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationTab({
    required BuildContext context,
    required Widget icon,
    required bool isActive,
    required bool isDarkMode,
    required AppColors appColors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with active state
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isActive
                    ? appColors.getPrimaryColor(isDarkMode).withOpacity(0.1)
                    : withoutColor,
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(10),
              ),
              child: icon,
            ),
          ],
        ),
      ),
    );
  }
}
