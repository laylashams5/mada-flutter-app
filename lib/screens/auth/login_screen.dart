import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mada/helpers/app_constants.dart';
import 'package:mada/helpers/check_connectivity.dart';
import 'package:mada/helpers/dialog_helper.dart';
import 'package:mada/helpers/loader_helper.dart';
import 'package:mada/helpers/shared_preferences.dart';
import 'package:mada/helpers/slide_route.dart';
import 'package:mada/helpers/validation_helper.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/screens/auth/forgot_password_screen.dart';
import 'package:mada/screens/auth/register_screen.dart';
import 'package:mada/services/api_service.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:mada/widgets/custom_button_widget.dart';
import 'package:mada/widgets/textfield_input_widget.dart';
import 'package:provider/provider.dart';

import '../../localization/localization_provider.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;
  final apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadRememberMe();
  }

  Future<void> _loadRememberMe() async {
    bool? rememberMe = await SharedPreferencesHelper.getBool('rememberMe');
    if (rememberMe != null && rememberMe) {
      String? email = await SharedPreferencesHelper.loadString('email');
      String? password = await SharedPreferencesHelper.loadString('password');
      if (email != null && password != null) {
        setState(() {
          _emailController.text = email;
          _passwordController.text = password;
          _rememberMe = rememberMe;
        });
      }
    }
  }

  Future<void> _saveRememberMe() async {
    await SharedPreferencesHelper.setBool('rememberMe', _rememberMe);
    if (_rememberMe) {
      await SharedPreferencesHelper.saveString('email', _emailController.text);
      await SharedPreferencesHelper.saveString(
          'password', _passwordController.text);
    } else {
      await SharedPreferencesHelper.remove('email');
      await SharedPreferencesHelper.remove('password');
    }
  }

  Future<void> login() async {
    final email = _emailController.text;
    final password = _passwordController.text;

    bool isConnected = await isInternetConnected();
    if (!isConnected) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('nointernet'));
      return;
    }
    if (email.isEmpty) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('emailrequired'));
      return;
    }
    if (!ValidationHelper.isValidEmail(email)) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('invalidemail'));
      return;
    }
    if (password.isEmpty) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('passwordrequired'));
      return;
    }
    if (!ValidationHelper.isValidPassword(password)) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('passwordtooshort'));
      return;
    }
    try {
      LoaderHelper.showLoader(context);
      final languageProvider = context.read<LocalizationProvider>();
      final loginResult = await apiService.postData(
          'auth/login',
          {
            "email": email,
            "password": password,
          },
          '',
          languageProvider.locale.languageCode);
      if (loginResult['success'] == true) {
        DialogHelper().showSuccessMessage(
            context, AppLocalizations.of(context)!.translate('loginsuccess'));
        LoaderHelper.hideLoader();
        final authToken = loginResult['data']['token'];
        SharedPreferencesHelper.saveString('token', authToken);
        SharedPreferencesHelper.setBool('userLoggedIn', true);
        await _saveRememberMe();
        Navigator.pushNamedAndRemoveUntil(context, '/navbar', (route) => false);
      } else {
        LoaderHelper.hideLoader();
        String errorMsg = loginResult['message'];

        if (loginResult['errors'] != null) {
          final errors = loginResult['errors'] as Map<String, dynamic>;
          errors.forEach((key, value) {
            if (value is List && value.isNotEmpty) {
              errorMsg += '\n- ${value.first}';
            }
          });
        }

        DialogHelper().showErrorMessage(context, errorMsg);
      }
    } catch (e) {
      LoaderHelper.hideLoader();
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('loginfailed'));
    }
  }

  Future<void> signInWithGoogle() async {
    // Implementation for Google Sign In
  }

  Future<void> signInWithFacebook() async {
    // Implementation for Facebook Sign In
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Logo and Branding
                            SvgPicture.asset(
                              AppConstants.splashLogo,
                              width: 90,
                              height: 90,
                            ),
                            const SizedBox(height: 50),

                            // Welcome Message with Emojis
                            Container(
                              width: inputWidth,
                              child: Row(
                                mainAxisAlignment: isRTL
                                    ? MainAxisAlignment.start
                                    : MainAxisAlignment.end,
                                children: [
                                  if (!isRTL) ...[
                                    Text(
                                      ' 👋👋 ',
                                      style: TextStyle(fontSize: 24),
                                    ),
                                    Text(
                                      ' ${AppLocalizations.of(context)!.translate('mada')} ',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: blackColor,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                  ],
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('welcome_to'),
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
                                    Text(
                                      ' ${AppLocalizations.of(context)!.translate('mada')} ',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: blackColor,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                    Text(
                                      ' 👋👋 ',
                                      style: TextStyle(fontSize: 24),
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
                                    .translate('login_description'),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: themeProvider.isDarkMode
                                      ? grayColor
                                      : blackColor,
                                  fontFamily: 'Cairo',
                                  fontWeight: FontWeight.w400,
                                ),
                                textAlign:
                                    isRTL ? TextAlign.right : TextAlign.left,
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Input Fields
                            SizedBox(
                              width: inputWidth,
                              child: Column(
                                crossAxisAlignment: isRTL
                                    ? CrossAxisAlignment.start
                                    : CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('email_phone'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: themeProvider.isDarkMode
                                          ? whiteColor
                                          : blackColor,
                                      fontFamily: 'Cairo',
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  TextfieldInputWidget(
                                    hintText: AppLocalizations.of(context)!
                                        .translate('enter_email_phone'),
                                    controller: _emailController,
                                    isPasswordField: false,
                                    keyboardType: TextInputType.emailAddress,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: inputWidth,
                              child: Column(
                                crossAxisAlignment: isRTL
                                    ? CrossAxisAlignment.start
                                    : CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!
                                        .translate('password'),
                                    style: TextStyle(
                                      fontSize: 14,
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

                            // Remember Me and Forgot Password
                            Container(
                                width: inputWidth,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Checkbox(
                                          value: _rememberMe,
                                          activeColor: primaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                          side: BorderSide(color: grayColor),
                                          onChanged: (bool? newValue) {
                                            setState(() {
                                              _rememberMe = newValue ?? false;
                                            });
                                          },
                                        ),
                                        Text(
                                          AppLocalizations.of(context)!
                                              .translate('remember_me'),
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: themeProvider.isDarkMode
                                                ? grayColor
                                                : blackColor,
                                            fontFamily: 'Cairo',
                                          ),
                                        ),
                                      ],
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.of(context).push(
                                          SlideRoute(
                                            screen: ForgotPasswordScreen(),
                                            duration: const Duration(
                                                milliseconds: 500),
                                          ),
                                        );
                                      },
                                      child: Text(
                                        AppLocalizations.of(context)!
                                            .translate('forgot_password'),
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'Cairo',
                                          color: primaryColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                            const SizedBox(height: 32),

                            // Login Button
                            SizedBox(
                              width: inputWidth,
                              child: CustomButtonWidget(
                                label: AppLocalizations.of(context)!
                                    .translate('login'),
                                onPressed: () {
                                  login();
                                  Navigator.pushNamedAndRemoveUntil(
                                      context, '/home', (route) => false);
                                },
                                textColor: whiteColor,
                                backgroundColor: primaryColor,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Create Account Link
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!
                                      .translate('new_member'),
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
                                    Navigator.of(context).push(
                                      SlideRoute(
                                        screen: RegisterScreen(),
                                        duration:
                                            const Duration(milliseconds: 500),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    ' ${AppLocalizations.of(context)!.translate('create_account_now')}',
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
                            // SizedBox(width: inputWidth, child: OrDividerWidget()),
                            // const SizedBox(height: 24),

                            // // Social Login Buttons
                            // SizedBox(
                            //   width: inputWidth,
                            //   child: Row(
                            //     mainAxisAlignment: MainAxisAlignment.center,
                            //     children: [
                            //       _buildSocialButton(
                            //         AppConstants.google,
                            //         () => signInWithGoogle(),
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
                            //         () => signInWithFacebook(),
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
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
}
