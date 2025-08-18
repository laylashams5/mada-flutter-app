import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mada/helpers/app_constants.dart';
import 'package:mada/helpers/check_connectivity.dart';
import 'package:mada/helpers/dialog_helper.dart';
import 'package:mada/helpers/slide_route.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/screens/auth/login_screen.dart';
import 'package:mada/screens/auth/verification_screen.dart';
import 'package:mada/services/api_service.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/textfield_input_widget.dart';
import 'package:provider/provider.dart';

import '../../localization/localization_provider.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final apiService = ApiService();

  bool _agreeToTerms = false;
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedCountryCode = '+971';
  final _usernameController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (_formKey.currentState!.validate() && _agreeToTerms) {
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
        final registerResult = await apiService.postData(
            'auth/register',
            {
              "username": _usernameController.text,
              "email": _emailController.text,
              "phone": _selectedCountryCode + _phoneController.text,
              "password": _passwordController.text,
            },
            '',
            languageProvider.locale.languageCode);

        if (registerResult['success'] == true) {
          DialogHelper().showSuccessMessage(context,
              AppLocalizations.of(context)!.translate('registersuccess'));
          Navigator.pushReplacementNamed(context, '/verification');
        } else {
          String errorMsg = registerResult['message'];
          if (registerResult['errors'] != null) {
            final errors = registerResult['errors'] as Map<String, dynamic>;
            errors.forEach((key, value) {
              if (value is List && value.isNotEmpty) {
                errorMsg += '\n- ${value.first}';
              }
            });
          }
          DialogHelper().showErrorMessage(context, errorMsg);
        }
      } catch (e) {
        DialogHelper().showErrorMessage(
            context, AppLocalizations.of(context)!.translate('registerfailed'));
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildSocialButton(
      String imagePath, VoidCallback onPressed, Color color, String label) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: whiteColor,
        ),
        child: Center(
          child: Image.asset(
            imagePath,
            width: 100,
            height: 100,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.account_circle,
                size: 24,
                color: color,
              );
            },
          ),
        ),
      ),
    );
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
      body: Directionality(
        textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
        child: GestureDetector(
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
                              const SizedBox(height: 60),
                              // Logo and Branding
                              SvgPicture.asset(
                                AppConstants.splashLogo,
                                width: 90,
                                height: 90,
                              ),
                              const SizedBox(height: 40),

                              // Registration Title with Rocket Icon
                              Container(
                                width: inputWidth,
                                child: Row(
                                  mainAxisAlignment: isRTL ? MainAxisAlignment.start : MainAxisAlignment.end,
                                  children: [
                                    if (!isRTL) ...[
                                      Text(
                                        '🚀',
                                        style: TextStyle(fontSize: 20),
                                      ),
                                      const SizedBox(width: 8),
                                    ],
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('create_new_account'),
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: themeProvider.isDarkMode
                                            ? whiteColor
                                            : blackColor,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                    if (isRTL) ...[
                                      const SizedBox(width: 8),
                                      Text(
                                        '🚀',
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: inputWidth,
                                child: Text(
                                  AppLocalizations.of(context)!
                                      .translate('register_description'),
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: themeProvider.isDarkMode
                                        ? grayColor
                                        : blackColor,
                                    fontFamily: 'Cairo',
                                    fontWeight: FontWeight.w400,
                                  ),
                                  textAlign: isRTL ? TextAlign.right : TextAlign.left,
                                ),
                              ),
                              const SizedBox(height: 32),

                              // Username Field
                              SizedBox(
                                width: inputWidth,
                                child: Column(
                                  crossAxisAlignment: isRTL ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('username'),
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
                                      hintText: AppLocalizations.of(context)!
                                          .translate('enter_username'),
                                      controller: _usernameController,
                                      isPasswordField: false,
                                      keyboardType: TextInputType.text,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Email Field
                              SizedBox(
                                width: inputWidth,
                                child: Column(
                                  crossAxisAlignment: isRTL ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('email'),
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
                                      hintText: AppLocalizations.of(context)!
                                          .translate('enter_email'),
                                      controller: _emailController,
                                      isPasswordField: false,
                                      keyboardType: TextInputType.emailAddress,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Phone Number Field
                              SizedBox(
                                width: inputWidth,
                                child: Column(
                                  crossAxisAlignment: isRTL ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('phone_number'),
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
                                    Container(
                                      decoration: BoxDecoration(
                                        color: themeProvider.isDarkMode
                                            ? darkBackgroundColor
                                            : whiteColor,
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: grayColor.withOpacity(0.3),
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          CountryCodePicker(
                                            onChanged: (country) {
                                              setState(() {
                                                _selectedCountryCode =
                                                    country.dialCode!;
                                              });
                                            },
                                            initialSelection: 'AE',
                                            favorite: ['+971', '+966', '+965'],
                                            showCountryOnly: false,
                                            showOnlyCountryWhenClosed: false,
                                            alignLeft: false,
                                            textStyle: TextStyle(
                                              color: themeProvider.isDarkMode
                                                  ? whiteColor
                                                  : blackColor,
                                              fontSize: 16,
                                            ),
                                          ),
                                          Expanded(
                                            child: TextField(
                                              controller: _phoneController,
                                              keyboardType: TextInputType.phone,
                                              decoration: InputDecoration(
                                                hintText: '(000) 000-0000',
                                                hintStyle: TextStyle(
                                                  color:
                                                      grayColor.withOpacity(0.7),
                                                  fontSize: 14,
                                                ),
                                                border: InputBorder.none,
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                        horizontal: 16,
                                                        vertical: 16),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Password Field
                              SizedBox(
                                width: inputWidth,
                                child: Column(
                                  crossAxisAlignment: isRTL ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('password'),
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
                                      controller: _passwordController,
                                      isPasswordField: true,
                                      obscureText: !_isPasswordVisible,
                                      toggleVisibility: () {
                                        setState(() {
                                          _isPasswordVisible =
                                              !_isPasswordVisible;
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
                                  crossAxisAlignment: isRTL ? CrossAxisAlignment.start : CrossAxisAlignment.end,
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

                              // Terms and Conditions
                              Container(
                                width: inputWidth,
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value: _agreeToTerms,
                                      activeColor: primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      side: BorderSide(color: grayColor),
                                      onChanged: (bool? newValue) {
                                        setState(() {
                                          _agreeToTerms = newValue ?? false;
                                        });
                                      },
                                    ),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: themeProvider.isDarkMode
                                                ? whiteColor
                                                : blackColor,
                                            fontFamily: 'Cairo',
                                          ),
                                          children: [
                                            TextSpan(
                                              text: AppLocalizations.of(context)!
                                                  .translate('agree_to_terms'),
                                            ),
                                            TextSpan(
                                              text:
                                                  ' ${AppLocalizations.of(context)!.translate('privacy_policy_terms')}',
                                              style: TextStyle(
                                                color: primaryColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 32),

                              // Create Account Button
                              SizedBox(
                                width: inputWidth,
                                child: CustomButtonWidget(
                                  label: AppLocalizations.of(context)!
                                      .translate('create_account'),
                                  onPressed: () {
                                    Navigator.pushReplacement(
                                        context,
                                        SlideRoute(
                                            screen: VerificationScreen(
                                          email: _emailController.text,
                                          verificationType: 'register',
                                        )));
                                  },
                                  textColor: whiteColor,
                                  backgroundColor: primaryColor,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Login Link
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('already_have_account'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: themeProvider.isDarkMode
                                          ? grayColor
                                          : blackColor,
                                      fontFamily: 'Cairo',
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pushReplacement(
                                        context,
                                        SlideRoute(
                                          screen: LoginScreen(),
                                          duration:
                                              const Duration(milliseconds: 500),
                                        ),
                                      );
                                    },
                                    child: Text(
                                      ' ${AppLocalizations.of(context)!.translate('login')}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'Cairo',
                                        color: primaryColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 24),

                              // Or Divider
                              // SizedBox(
                              //     width: inputWidth, child: OrDividerWidget()),
                              // const SizedBox(height: 24),

                              // // Social Login Buttons
                              // SizedBox(
                              //   width: inputWidth,
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.center,
                              //     children: [
                              //       _buildSocialButton(
                              //         AppConstants.google,
                              //         () {},
                              //         redColor,
                              //         AppLocalizations.of(context)!
                              //             .translate('google'),
                              //       ),
                              //       _buildSocialButton(
                              //         AppConstants.apple,
                              //         () {},
                              //         blackColor,
                              //         AppLocalizations.of(context)!
                              //             .translate('apple'),
                              //       ),
                              //       _buildSocialButton(
                              //         AppConstants.facebook,
                              //         () {},
                              //         blueColor,
                              //         AppLocalizations.of(context)!
                              //             .translate('facebook'),
                              //       ),
                              //     ],
                              //   ),
                              // ),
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
      ),
    );
  }
}