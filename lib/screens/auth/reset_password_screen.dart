import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mada/helpers/app_constants.dart';
import 'package:mada/helpers/check_connectivity.dart';
import 'package:mada/helpers/dialog_helper.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/services/api_service.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/textfield_input_widget.dart';
import 'package:provider/provider.dart';

import '../../localization/localization_provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  final String verificationCode;

  const ResetPasswordScreen({
    Key? key,
    required this.email,
    required this.verificationCode,
  }) : super(key: key);

  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  final apiService = ApiService();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleResetPassword() async {
    if (_formKey.currentState!.validate()) {
      if (_newPasswordController.text != _confirmPasswordController.text) {
        DialogHelper().showErrorMessage(context,
            AppLocalizations.of(context)!.translate('passwords_not_match'));
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        bool isConnected = await isInternetConnected();
        if (!isConnected) {
          DialogHelper().showErrorMessage(
              context, AppLocalizations.of(context)!.translate('nointernet'));
          return;
        }

        final languageProvider = context.read<LocalizationProvider>();
        final resetResult = await apiService.postData(
            'auth/reset-password',
            {
              "email": widget.email,
              "code": widget.verificationCode,
              "new_password": _newPasswordController.text,
            },
            '',
            languageProvider.locale.languageCode);

        if (resetResult['success'] == true) {
          DialogHelper().showSuccessMessage(
              context,
              AppLocalizations.of(context)!
                  .translate('password_reset_success'));

          // التوجه إلى شاشة تسجيل الدخول
          Navigator.pushNamedAndRemoveUntil(
              context, '/login', (route) => false);
        } else {
          String errorMsg = resetResult['message'];
          if (resetResult['errors'] != null) {
            final errors = resetResult['errors'] as Map<String, dynamic>;
            errors.forEach((key, value) {
              if (value is List && value.isNotEmpty) {
                errorMsg += '\n- ${value.first}';
              }
            });
          }
          DialogHelper().showErrorMessage(context, errorMsg);
        }
      } catch (e) {
        DialogHelper().showErrorMessage(context,
            AppLocalizations.of(context)!.translate('password_reset_failed'));
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LocalizationProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    const double inputWidth = 350;
    final bool isRTL = languageProvider.locale.languageCode == 'ar';

    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: themeProvider.isDarkMode ? blackColor : whiteColor,
      statusBarIconBrightness:
          themeProvider.isDarkMode ? Brightness.light : Brightness.dark,
    ));

    return Scaffold(
      backgroundColor: themeProvider.isDarkMode ? blackColor : whiteColor,
      extendBodyBehindAppBar: true,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Logo and Branding
                            SvgPicture.asset(
                              AppConstants.splashLogo,
                              width: 90,
                              height: 90,
                            ),
                            const SizedBox(height: 40),

                            // Reset Password Title
                            Container(
                              width: inputWidth,
                              child: Text(
                                AppLocalizations.of(context)!
                                    .translate('reset_password'),
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: themeProvider.isDarkMode
                                      ? whiteColor
                                      : blackColor,
                                  fontFamily: 'Cairo',
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Description
                            Container(
                              width: inputWidth,
                              child: Text(
                                AppLocalizations.of(context)!
                                    .translate('new_password_different'),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: themeProvider.isDarkMode
                                      ? grayColor
                                      : blackColor,
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),

                            // New Password Field
                            SizedBox(
                              width: inputWidth,
                              child: Column(
                                crossAxisAlignment: isRTL
                                    ? CrossAxisAlignment.start
                                    : CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('new_password'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: themeProvider.isDarkMode
                                          ? whiteColor
                                          : blackColor,
                                      fontFamily: 'Cairo',
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  TextfieldInputWidget(
                                    hintText: '........',
                                    controller: _newPasswordController,
                                    isPasswordField: true,
                                    obscureText: !_isNewPasswordVisible,
                                    toggleVisibility: () {
                                      setState(() {
                                        _isNewPasswordVisible =
                                            !_isNewPasswordVisible;
                                      });
                                    },
                                    keyboardType: TextInputType.visiblePassword,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),

                            // Confirm Password Field
                            SizedBox(
                              width: inputWidth,
                              child: Column(
                                crossAxisAlignment: isRTL
                                    ? CrossAxisAlignment.start
                                    : CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('confirm_password'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: themeProvider.isDarkMode
                                          ? whiteColor
                                          : blackColor,
                                      fontFamily: 'Cairo',
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  TextfieldInputWidget(
                                    hintText: '........',
                                    controller: _confirmPasswordController,
                                    isPasswordField: true,
                                    obscureText: !_isConfirmPasswordVisible,
                                    toggleVisibility: () {
                                      setState(() {
                                        _isConfirmPasswordVisible =
                                            !_isConfirmPasswordVisible;
                                      });
                                    },
                                    keyboardType: TextInputType.visiblePassword,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Save Password Button
                            SizedBox(
                              width: inputWidth,
                              child: CustomButtonWidget(
                                label: AppLocalizations.of(context)!
                                    .translate('save_password'),
                                onPressed:
                                    _isLoading ? null : _handleResetPassword,
                                textColor: whiteColor,
                                backgroundColor: primaryColor,
                              ),
                            ),
                            const SizedBox(height: 40),

                            // Back to Login Link
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamedAndRemoveUntil(
                                    context, '/login', (route) => false);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  if (isRTL) ...[
                                    Icon(
                                      Icons.arrow_back_ios,
                                      size: 16,
                                      color: primaryColor,
                                    ),
                                    const SizedBox(width: 8),
                                  ],
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('back_to_login'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'Cairo',
                                      color: primaryColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  if (!isRTL) ...[
                                    const SizedBox(width: 8),
                                    Icon(
                                      Icons.arrow_back_ios,
                                      size: 16,
                                      color: primaryColor,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
