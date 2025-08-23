import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';

class SettingsSection extends StatelessWidget {
  final String title;
  final ThemeProvider themeProvider;
  final List<Widget> children;

  const SettingsSection({
    super.key,
    required this.title,
    required this.themeProvider,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = AppColors();
    final isDarkMode = themeProvider.isDarkMode;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Container(
            margin: const EdgeInsets.only(bottom: 16, left: 4),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: appColors.getPrimaryColor(isDarkMode),
              ),
            ),
          ),
          // Section Content
          Container(
            decoration: BoxDecoration(
              color: appColors.getCardColor(isDarkMode),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
