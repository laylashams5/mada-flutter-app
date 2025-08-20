import 'package:flutter/material.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = LocalizationHelper.isDarkMode(context);
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment:
            isArabic ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          // Profile Picture Section
          Center(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: appColors.getPrimaryColor(isDarkMode),
                      width: 4,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: withoutColor,
                    child: ClipOval(
                      child: Image.asset(
                        'assets/imgs/avatar.png',
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  isArabic ? 'انتصار المجذوب' : 'Intisar Al-Majzoub',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: appColors.getTextPrimaryColor(isDarkMode),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  LocalizationHelper.getString(context, 'engineer'),
                  style: TextStyle(
                    fontSize: 16,
                    color: appColors.getTextSecondaryColor(isDarkMode),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: appColors.getPrimaryColor(isDarkMode).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'مهندس معتمد',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: appColors.getPrimaryColor(isDarkMode),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // Profile Options
          _buildProfileOption(
            context,
            Icons.edit,
            LocalizationHelper.getString(context, 'edit_profile'),
            'تعديل المعلومات الشخصية',
            isDarkMode,
            appColors,
          ),
          
          _buildProfileOption(
            context,
            Icons.settings,
            LocalizationHelper.getString(context, 'settings'),
            'إعدادات التطبيق',
            isDarkMode,
            appColors,
          ),
          
          _buildProfileOption(
            context,
            Icons.notifications,
            'الإشعارات',
            'إعدادات الإشعارات',
            isDarkMode,
            appColors,
          ),
          
          _buildProfileOption(
            context,
            Icons.security,
            'الأمان',
            'كلمة المرور والمصادقة',
            isDarkMode,
            appColors,
          ),
          
          _buildProfileOption(
            context,
            Icons.help,
            LocalizationHelper.getString(context, 'help_support'),
            'المساعدة والدعم الفني',
            isDarkMode,
            appColors,
          ),
          
          _buildProfileOption(
            context,
            Icons.info,
            'حول التطبيق',
            'معلومات الإصدار',
            isDarkMode,
            appColors,
          ),
          
          const SizedBox(height: 24),
          
          // Logout Button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.red.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.logout,
                  color: Colors.red,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  LocalizationHelper.getString(context, 'logout'),
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(BuildContext context, IconData icon, String title,
      String subtitle, bool isDarkMode, AppColors appColors) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: appColors.getCardColor(isDarkMode),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: appColors.getShimmerBaseColor(isDarkMode).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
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
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: appColors.getTextSecondaryColor(isDarkMode),
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: appColors.getIconColor(isDarkMode),
          size: 16,
        ),
        onTap: () {
          // Handle profile option tap
        },
      ),
    );
  }
}
