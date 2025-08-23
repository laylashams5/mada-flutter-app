import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';

import '../theme/app_theme.dart';

class HeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onNavigationTap;
  final IconData? navigationIcon;
  final double? buttonSize;
  final double? iconSize;
  final Color? buttonColor;
  final Color? iconColor;

  const HeaderWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.onNavigationTap,
    this.navigationIcon,
    this.buttonSize,
    this.iconSize,
    this.buttonColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = AppColors();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final isArabic = AppLocalizations.of(context)!.locale.languageCode == 'ar';
    
    // Choose arrow direction based on language
    final defaultArrowIcon = isArabic 
        ? Icons.keyboard_arrow_right 
        : Icons.keyboard_arrow_left;
    
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          // Navigation Button
          if (onNavigationTap != null)
            Container(
              width: buttonSize ?? 50,
              height: buttonSize ?? 50,
              decoration: BoxDecoration(
                color: buttonColor ?? grayColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: IconButton(
                  onPressed: onNavigationTap,
                  icon: Icon(
                    navigationIcon ?? defaultArrowIcon,
                    color: iconColor ?? appColors.getIconColor(isDarkMode),
                    size: iconSize ?? 24,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),
            ),
          
          if (onNavigationTap != null) const SizedBox(width: 20),
          
          // Title and Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode
                        ? appColors.getTextPrimaryColor(isDarkMode)
                        : blackColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDarkMode
                        ? appColors.getTextSecondaryColor(isDarkMode)
                        : blackColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 