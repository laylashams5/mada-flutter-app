import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final ThemeProvider themeProvider;

  const CustomListTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    this.onTap,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    final appColors = AppColors();
    final isDarkMode = themeProvider.isDarkMode;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: appColors.getBorderColor(isDarkMode).withOpacity(0.1),
            width: 0.5,
          ),
        ),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: appColors.getPrimaryColor(isDarkMode).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: appColors.getPrimaryColor(isDarkMode),
            size: 24,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: appColors.getTextPrimaryColor(isDarkMode),
          ),
        ),
        subtitle: subtitle != null ? Text(
          subtitle!,
          style: TextStyle(
            fontSize: 14,
            color: appColors.getTextSecondaryColor(isDarkMode),
          ),
        ) : null,
        trailing: Icon(
          Icons.arrow_forward_ios_outlined,
          color: appColors.getIconColor(isDarkMode),
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
}
