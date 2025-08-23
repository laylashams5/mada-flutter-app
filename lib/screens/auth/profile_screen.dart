import 'package:flutter/material.dart';
import 'package:mada/helpers/app_constants.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/widgets/custom_button_widget.dart';

import '../../localization/localization_helper.dart';
import '../../theme/app_theme.dart';
import '../settings/app_settings_screen.dart';
import '../settings/help_support_screen.dart';
import '../settings/privacy_policy_screen.dart';
import '../settings/terms_of_use_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final isArabic = LocalizationHelper.isArabic(context);
    final appColors = AppColors();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Picture Section
          Center(
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: withoutColor,
                    child: ClipOval(
                      child: Image.asset(
                        AppConstants.profile,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)!.translate('user_name'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: appColors.getTextPrimaryColor(isDarkMode),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  AppLocalizations.of(context)!.translate('user_email'),
                  style: TextStyle(
                    fontSize: 16,
                    color: appColors.getTextSecondaryColor(isDarkMode),
                  ),
                ),
                const SizedBox(height: 16),
                CustomButtonWidget(
                  width: MediaQuery.of(context).size.width * 0.5,
                  backgroundColor: appColors.getPrimaryColor(isDarkMode),
                  textColor: whiteColor,
                  onPressed: () => _navigateToEditProfile(context),
                  label:
                      AppLocalizations.of(context)!.translate('edit_profile'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          _buildProfileOption(
            context,
            Icons.settings_outlined,
            AppLocalizations.of(context)!.translate('app_settings'),
            AppLocalizations.of(context)!.translate('customize_app'),
            isDarkMode,
            appColors,
            onTap: () => _navigateToAppSettings(context),
          ),
          const SizedBox(height: 10),

          _buildProfileOption(
            context,
            Icons.description_outlined,
            AppLocalizations.of(context)!.translate('terms_of_use'),
            AppLocalizations.of(context)!.translate('terms_conditions'),
            isDarkMode,
            appColors,
            onTap: () => _navigateToTermsOfUse(context),
          ),
          const SizedBox(height: 10),

          _buildProfileOption(
            context,
            Icons.privacy_tip_outlined,
            AppLocalizations.of(context)!.translate('privacy_policy'),
            AppLocalizations.of(context)!.translate('data_protection'),
            isDarkMode,
            appColors,
            onTap: () => _navigateToPrivacyPolicy(context),
          ),

          const SizedBox(height: 10),

          _buildProfileOption(
            context,
            Icons.help_outline_outlined,
            AppLocalizations.of(context)!.translate('help_support'),
            AppLocalizations.of(context)!.translate('faq_support'),
            isDarkMode,
            appColors,
            onTap: () => _navigateToFAQ(context),
          ),

          const SizedBox(height: 20),

          // Delete Account Button
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: warningColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.delete_forever_outlined,
                  color: warningColor,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.translate('delete_account'),
                  style: TextStyle(
                    color: warningColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Logout Button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: errorColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.logout_outlined,
                  color: errorColor,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Text(
                  AppLocalizations.of(context)!.translate('logout'),
                  style: TextStyle(
                    color: errorColor,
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

  Widget _buildProfileOption(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    bool isDarkMode,
    AppColors appColors, {
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 0),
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
          Icons.arrow_forward_ios_outlined,
          color: appColors.getIconColor(isDarkMode),
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }

  // Navigation Methods
  void _navigateToEditProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EditProfileScreen(),
      ),
    );
  }

  void _navigateToNotifications(BuildContext context) {
    // TODO: Navigate to notifications screen
    _showComingSoonDialog(
        context, AppLocalizations.of(context)!.translate('notifications'));
  }

  void _navigateToAppSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AppSettingsScreen(),
      ),
    );
  }

  void _navigateToTermsOfUse(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TermsOfUseScreen(),
      ),
    );
  }

  void _navigateToPrivacyPolicy(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PrivacyPolicyScreen(),
      ),
    );
  }

  void _navigateToFAQ(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HelpSupportScreen(),
      ),
    );
  }

  void _showComingSoonDialog(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('قريباً'),
        content: Text('ميزة $feature ستكون متاحة قريباً'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('حسناً'),
          ),
        ],
      ),
    );
  }
}
