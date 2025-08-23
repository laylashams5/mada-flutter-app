import 'package:flutter/material.dart';
import 'package:mada/helpers/shared_preferences.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/localization/localization_provider.dart';
import 'package:mada/screens/auth/change_password_screen.dart';
import 'package:mada/screens/settings/help_support_screen.dart';
import 'package:mada/screens/settings/privacy_policy_screen.dart';
import 'package:mada/screens/settings/settings_widgets/custom_list_tile.dart';
import 'package:mada/screens/settings/settings_widgets/custom_switch_tile.dart';
import 'package:mada/screens/settings/settings_widgets/settings_section.dart';
import 'package:mada/screens/settings/terms_of_use_screen.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:mada/widgets/custom_app_bar.dart';
import 'package:provider/provider.dart';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen>
    with TickerProviderStateMixin {
  bool _notificationsEnabled = true;
  bool isLanguageEnglish = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _loadCurrentLanguage();
  }

  void _loadCurrentLanguage() {
    final currentLanguage =
        SharedPreferencesHelper.loadString('selectedLanguage');
    setState(() {
      isLanguageEnglish = currentLanguage == 'en';
    });
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleDarkMode(ThemeProvider themeProvider) {
    themeProvider.toggleTheme();
  }

  void _changeLanguage(bool isSelectedLanguage) async {
    final languageProvider = context.read<LocalizationProvider>();
    final newLocale =
        isSelectedLanguage ? const Locale('en', '') : const Locale('ar', '');
    languageProvider.setLocale(newLocale);
    AppLocalizations.delegate.load(newLocale);
    SharedPreferencesHelper.saveString(
        'selectedLanguage', newLocale.languageCode);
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

  void _navigateToChangePassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChangePasswordScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider =
        Provider.of<LocalizationProvider>(context, listen: true);
    final isDarkMode = themeProvider.isDarkMode;
    final appColors = AppColors();

    return Scaffold(
      backgroundColor: isDarkMode
          ? appColors.getBackgroundColor(isDarkMode)
          : whitegreyColor,
      appBar: CustomAppBar(
        titleText: Text(
          AppLocalizations.of(context)!.translate('app_settings'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily:
                Theme.of(context).brightness == Brightness.dark ? 'Tajawal' : 'Cairo',
          ),
        ),
        backgroundColor: whiteColor,
        bottomBorderColor: withoutColor,
        icon: Icons.arrow_back_ios,
        onBackPress: () => Navigator.of(context).pop(),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 10),
            _buildGeneralSettingsSection(themeProvider, appColors),
            _buildSecuritySettingsSection(themeProvider, appColors),
            _buildAboutSettingsSection(themeProvider, appColors),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneralSettingsSection(
      ThemeProvider themeProvider, AppColors appColors) {
    return SettingsSection(
      title: AppLocalizations.of(context)!.translate('general'),
      themeProvider: themeProvider,
      children: [
        CustomSwitchTile(
          title: AppLocalizations.of(context)!.translate('dark_mode'),
          icon: Icons.dark_mode_outlined,
          value: themeProvider.isDarkMode,
          onChanged: (bool value) {
            setState(() {
              _toggleDarkMode(themeProvider);
            });
          },
          themeProvider: themeProvider,
        ),
        CustomSwitchTile(
          title: AppLocalizations.of(context)!.translate('language'),
          icon: Icons.language,
          value: isLanguageEnglish,
          onChanged: (bool value) {
            _changeLanguage(value);
          },
          themeProvider: themeProvider,
        ),
        CustomSwitchTile(
          title: AppLocalizations.of(context)!.translate('enable_notifications'),
          icon: Icons.notifications_outlined,
          value: _notificationsEnabled,
          onChanged: (bool value) {
            setState(() {
              _notificationsEnabled = value;
            });
          },
          themeProvider: themeProvider,
        ),
      ],
    );
  }

  Widget _buildSecuritySettingsSection(
      ThemeProvider themeProvider, AppColors appColors) {
    return SettingsSection(
      title: AppLocalizations.of(context)!.translate('security'),
      themeProvider: themeProvider,
      children: [
        CustomListTile(
          title: AppLocalizations.of(context)!.translate('change_password'),
          icon: Icons.lock_outline,
          onTap: () => _navigateToChangePassword(context),
          themeProvider: themeProvider,
        ),
      ],
    );
  }

  Widget _buildAboutSettingsSection(
      ThemeProvider themeProvider, AppColors appColors) {
    return SettingsSection(
      title: AppLocalizations.of(context)!.translate('about'),
      themeProvider: themeProvider,
      children: [
        CustomListTile(
          title: AppLocalizations.of(context)!.translate('app_version'),
          subtitle: '1.0.0',
          icon: Icons.info_outline,
          onTap: () {},
          themeProvider: themeProvider,
        ),
        CustomListTile(
          title: AppLocalizations.of(context)!.translate('terms_of_use'),
          icon: Icons.description_outlined,
          onTap: () => _navigateToTermsOfUse(context),
          themeProvider: themeProvider,
        ),
        CustomListTile(
          title: AppLocalizations.of(context)!.translate('privacy_policy'),
          icon: Icons.privacy_tip_outlined,
          onTap: () => _navigateToPrivacyPolicy(context),
          themeProvider: themeProvider,
        ),
        CustomListTile(
          title: AppLocalizations.of(context)!.translate('help_support'),
          icon: Icons.help_outline,
          onTap: () => _navigateToFAQ(context),
          themeProvider: themeProvider,
        ),
      ],
    );
  }
}
