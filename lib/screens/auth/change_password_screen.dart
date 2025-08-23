import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mada/helpers/check_connectivity.dart';
import 'package:mada/helpers/dialog_helper.dart';
import 'package:mada/helpers/loader_helper.dart';
import 'package:mada/helpers/shared_preferences.dart';
import 'package:mada/helpers/validation_helper.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/services/api_service.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:mada/widgets/custom_app_bar.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/textfield_input_widget.dart';
import 'package:provider/provider.dart';

import '../../localization/localization_provider.dart';

class ChangePasswordScreen extends StatefulWidget {
  @override
  _ChangePasswordScreenState createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen>
    with TickerProviderStateMixin {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _retypePasswordController =
      TextEditingController();
  bool _isPasswordVisible = false;
  bool _isPasswordVisible1 = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final apiService = ApiService();
  final token = SharedPreferencesHelper.loadString('token');

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutQuart,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _passwordController.dispose();
    _retypePasswordController.dispose();
    super.dispose();
  }

  Future<void> changePassword() async {
    final password = _passwordController.text;
    final confirmPassword = _retypePasswordController.text;
    bool isConnected = await isInternetConnected();
    if (!isConnected) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('nointernet'));
      return;
    }
    if (ValidationHelper.isEmpty(password)) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('passwordrequired'));
      return;
    }
    if (!ValidationHelper.isStrongPassword(password)) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('weakpassword'));
      return;
    }
    if (!ValidationHelper.doPasswordsMatch(password, confirmPassword)) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('passwordnomatch'));
      return;
    }
    try {
      LoaderHelper.showLoader(context);
      final languageProvider = context.read<LocalizationProvider>();
      final passwordResult = await apiService.postData(
          'profile/change-password',
          {
            "password": password,
            "password_confirmation": confirmPassword,
          },
          token,
          languageProvider.locale.languageCode);
      debugPrint('gggg $passwordResult');
      if (passwordResult['status'] == true) {
        DialogHelper().showSuccessMessage(context,
            AppLocalizations.of(context)!.translate('passwordchangesuccess'));
        LoaderHelper.hideLoader();
        // Clear the form after successful change
        _passwordController.clear();
        _retypePasswordController.clear();
      } else {}
    } catch (e) {
      LoaderHelper.hideLoader();
      DialogHelper().showErrorMessage(context,
          AppLocalizations.of(context)!.translate('passwordchangefailed'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isTablet = screenSize.width > 600;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final appColors = AppColors();

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: themeProvider.isDarkMode ? blackColor : whiteColor,
      statusBarIconBrightness:
          themeProvider.isDarkMode ? Brightness.light : Brightness.dark,
    ));
    return Scaffold(
      backgroundColor: appColors.getBackgroundColor(isDarkMode),
      appBar: CustomAppBar(
        titleText: Text(
          AppLocalizations.of(context)!.translate('changePassword'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: appColors.getSurfaceColor(isDarkMode),
        icon: Icons.arrow_back_ios,
        bottomBorderColor: appColors.getBorderColor(isDarkMode),
        onBackPress: () {
          Navigator.of(context).pop();
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 40.0 : 20.0,
              vertical: 20.0,
            ),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),

                    // Header Section with Icon
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: appColors.getPrimaryColor(isDarkMode)
                            .withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.lock_outline,
                        size: 48,
                        color: appColors.getPrimaryColor(isDarkMode),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      AppLocalizations.of(context)!.translate('changePassword'),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: appColors.getTextPrimaryColor(isDarkMode),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      AppLocalizations.of(context)!
                          .translate('create_new_password'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: appColors.getTextSecondaryColor(isDarkMode),
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Form Card
                    Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        maxWidth: isTablet ? 500 : double.infinity,
                      ),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: appColors.getCardColor(isDarkMode),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: isDarkMode
                                ? blackColor.withOpacity(0.3)
                                : blackColor.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // New Password Field
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.8,
                            child: TextfieldInputWidget(
                              hintText: AppLocalizations.of(context)!
                                  .translate('password'),
                              controller: _passwordController,
                              isPasswordField: true,
                              obscureText: !_isPasswordVisible,
                              toggleVisibility: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                              keyboardType: TextInputType.visiblePassword,
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.8,
                            child: TextfieldInputWidget(
                              hintText: AppLocalizations.of(context)!
                                  .translate('retypePassword'),
                              controller: _retypePasswordController,
                              isPasswordField: true,
                              obscureText: !_isPasswordVisible1,
                              toggleVisibility: () {
                                setState(() {
                                  _isPasswordVisible1 = !_isPasswordVisible1;
                                });
                              },
                              keyboardType: TextInputType.visiblePassword,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Password Requirements
                          _buildPasswordRequirements(),

                          const SizedBox(height: 32),

                          // Change Password Button
                          Container(
                            height: 50,
                            child: CustomButtonWidget(
                              label: AppLocalizations.of(context)!
                                  .translate('confirm'),
                              onPressed: () {
                                changePassword();
                              },
                              backgroundColor:
                                  appColors.getPrimaryColor(isDarkMode),
                              textColor: whiteColor,
                            ),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordRequirements() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // color: appColors.getCheckoutHeaderColor(isDarkMode),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 16,
                color: secondaryColor,
              ),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!
                    .translate('password_requirements'),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  // color: appColors.getTextPrimaryColor(isDarkMode),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildRequirementItem(
              AppLocalizations.of(context)!.translate('at_least_8_characters')),
          _buildRequirementItem(
              AppLocalizations.of(context)!.translate('include_upper_lower')),
          _buildRequirementItem(
              AppLocalizations.of(context)!.translate('include_number')),
          _buildRequirementItem(
              AppLocalizations.of(context)!.translate('include_special_char')),
        ],
      ),
    );
  }

  Widget _buildRequirementItem(String requirement) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_outline,
            size: 14,
            // color: appColors.getTextSecondaryColor(isDarkMode),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              requirement,
              style: TextStyle(
                fontSize: 12,
                // color: appColors.getTextSecondaryColor(isDarkMode),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
