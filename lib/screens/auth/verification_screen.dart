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
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';

import '../../localization/localization_provider.dart';

class VerificationScreen extends StatefulWidget {
  final String email;
  final String verificationType; // 'register' or 'forgot_password'

  const VerificationScreen({
    Key? key,
    required this.email,
    this.verificationType = 'register',
  }) : super(key: key);

  @override
  _VerificationScreenState createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isResendLoading = false;
  int _resendCountdown = 60;
  bool _canResend = false;
  final apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _startResendCountdown();
  }

  void _startResendCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (_resendCountdown > 0) {
            _resendCountdown--;
            _startResendCountdown();
          } else {
            _canResend = true;
          }
        });
      }
    });
  }

  void _resetResendCountdown() {
    setState(() {
      _resendCountdown = 60;
      _canResend = false;
    });
    _startResendCountdown();
  }

  Future<void> _verifyCode() async {
    if (_otpController.text.length != 6) {
      DialogHelper().showErrorMessage(context,
          AppLocalizations.of(context)!.translate('enter_complete_code'));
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
      final verifyResult = await apiService.postData(
          'auth/verify',
          {
            "email": widget.email,
            "code": _otpController.text,
            "type": widget.verificationType,
          },
          '',
          languageProvider.locale.languageCode);

      if (verifyResult['success'] == true) {
        DialogHelper().showSuccessMessage(context,
            AppLocalizations.of(context)!.translate('verification_success'));

        if (widget.verificationType == 'register') {
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        } else {
          Navigator.pushNamedAndRemoveUntil(
              context, '/reset-password', (route) => false);
        }
      } else {
        String errorMsg = verifyResult['message'];
        if (verifyResult['errors'] != null) {
          final errors = verifyResult['errors'] as Map<String, dynamic>;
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
          AppLocalizations.of(context)!.translate('verification_failed'));

      Navigator.pushNamedAndRemoveUntil(
          context, '/reset-password', (route) => false);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _resendCode() async {
    if (!_canResend) return;

    setState(() {
      _isResendLoading = true;
    });

    try {
      bool isConnected = await isInternetConnected();
      if (!isConnected) {
        DialogHelper().showErrorMessage(
            context, AppLocalizations.of(context)!.translate('nointernet'));
        return;
      }

      final languageProvider = context.read<LocalizationProvider>();
      final resendResult = await apiService.postData(
          'auth/resend',
          {
            "email": widget.email,
            "type": widget.verificationType,
          },
          '',
          languageProvider.locale.languageCode);

      if (resendResult['success'] == true) {
        DialogHelper().showSuccessMessage(
            context, AppLocalizations.of(context)!.translate('code_resent'));
        _resetResendCountdown();
      } else {
        DialogHelper().showErrorMessage(
            context, resendResult['message'] ?? 'Failed to resend code');
      }
    } catch (e) {
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('resend_failed'));
    } finally {
      setState(() {
        _isResendLoading = false;
      });
    }
  }

  String _getMaskedEmail() {
    if (widget.email.isEmpty) return '';
    final parts = widget.email.split('@');
    if (parts.length != 2) return widget.email;

    final username = parts[0];
    final domain = parts[1];

    if (username.length <= 2) return widget.email;

    final maskedUsername = username[0] +
        '*' * (username.length - 2) +
        username[username.length - 1];
    return '$maskedUsername@$domain';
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
                              // Logo and Branding
                              SvgPicture.asset(
                                AppConstants.splashLogo,
                                width: 90,
                                height: 90,
                              ),
                              const SizedBox(height: 40),

                              // Account Confirmation Title
                              Container(
                                width: inputWidth,
                                child: Text(
                                  widget.verificationType == 'register'
                                      ? AppLocalizations.of(context)!
                                          .translate('account_confirmation')
                                      : AppLocalizations.of(context)!
                                          .translate('confirm_reset_code'),
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: themeProvider.isDarkMode
                                        ? whiteColor
                                        : blackColor,
                                    fontFamily: 'Cairo',
                                  ),
                                  textAlign: isRTL ? TextAlign.right : TextAlign.left,
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Email Information
                              Container(
                                width: inputWidth,
                                child: Column(
                                  crossAxisAlignment: isRTL ? CrossAxisAlignment.start : CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('verification_sent'),
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: themeProvider.isDarkMode
                                            ? grayColor
                                            : blackColor,
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      _getMaskedEmail(),
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: themeProvider.isDarkMode
                                            ? grayColor
                                            : blackColor,
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.w500,
                                      ),
                                      textAlign: isRTL ? TextAlign.right : TextAlign.left,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 32),

                              // OTP Input Instructions
                              Container(
                                width: inputWidth,
                                child: Text(
                                  AppLocalizations.of(context)!
                                      .translate('enter_6_digit_code'),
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
                              const SizedBox(height: 24),

                              // OTP Input Fields
                              Container(
                                width: inputWidth,
                                child: PinCodeTextField(
                                  appContext: context,
                                  length: 6,
                                  controller: _otpController,
                                  onChanged: (value) {},
                                  onCompleted: (value) {
                                    _verifyCode();
                                  },
                                  pinTheme: PinTheme(
                                    shape: PinCodeFieldShape.box,
                                    borderRadius: BorderRadius.circular(8),
                                    fieldHeight: 50,
                                    fieldWidth: 50,
                                    activeFillColor: themeProvider.isDarkMode
                                        ? darkBackgroundColor
                                        : whiteColor,
                                    activeColor: primaryColor,
                                    selectedColor: primaryColor,
                                    inactiveColor: grayColor.withOpacity(0.3),
                                    selectedFillColor: themeProvider.isDarkMode
                                        ? darkBackgroundColor
                                        : whiteColor,
                                    inactiveFillColor: themeProvider.isDarkMode
                                        ? darkBackgroundColor
                                        : whiteColor,
                                  ),
                                  keyboardType: TextInputType.number,
                                  enableActiveFill: true,
                                  animationType: AnimationType.fade,
                                  textStyle: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: themeProvider.isDarkMode
                                        ? whiteColor
                                        : blackColor,
                                    fontFamily: 'Cairo',
                                  ),
                                ),
                              ),
                              const SizedBox(height: 32),

                              // Confirm Code Button
                              SizedBox(
                                width: inputWidth,
                                child: CustomButtonWidget(
                                  label: AppLocalizations.of(context)!
                                      .translate('confirm_code'),
                                  onPressed: _isLoading ? null : _verifyCode,
                                  textColor: whiteColor,
                                  backgroundColor: primaryColor,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Resend Code Section
                              Container(
                                width: inputWidth,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      AppLocalizations.of(context)!
                                          .translate('didnt_receive_code'),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: themeProvider.isDarkMode
                                            ? grayColor
                                            : blackColor,
                                        fontFamily: 'Cairo',
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: _canResend && !_isResendLoading
                                          ? _resendCode
                                          : null,
                                      child: Text(
                                        _canResend
                                            ? AppLocalizations.of(context)!
                                                .translate('resend')
                                            : '${AppLocalizations.of(context)!.translate('resend')} (${_resendCountdown}s)',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'Cairo',
                                          color: _canResend
                                              ? primaryColor
                                              : grayColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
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
      ),
    );
  }
}