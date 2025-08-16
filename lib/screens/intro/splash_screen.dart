import 'package:flutter/material.dart';
import 'package:mada/helpers/app_constants.dart';
import 'package:mada/helpers/shared_preferences.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/localization/localization_provider.dart';
import 'package:mada/screens/auth/login_screen.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  bool isLoggedIn = false;
  late AnimationController _logoController;
  late AnimationController _textController;
  late AnimationController _progressController;

  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _textFadeAnimation;
  late Animation<Offset> _textSlideAnimation;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _checkLoginStatus();
    _startAnimationSequence();
  }

  void _initializeAnimations() {
    // Logo animations
    _logoController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    ));

    _logoScaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    // Text animations
    _textController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );

    _textFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeIn,
    ));

    _textSlideAnimation = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Curves.easeOut,
    ));

    // Progress animation
    _progressController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimationSequence() async {
    // Start logo animation
    _logoController.forward();

    // Start text animation after 500ms
    await Future.delayed(Duration(milliseconds: 500));
    if (mounted) _textController.forward();

    // Start progress animation after another 500ms
    await Future.delayed(Duration(milliseconds: 500));
    if (mounted) _progressController.forward();

    // Navigate after total 3 seconds
    await Future.delayed(Duration(milliseconds: 1500));
    if (mounted) _navigateToNextPage();
  }

  void _checkLoginStatus() async {
    isLoggedIn = SharedPreferencesHelper.getBool('userLoggedIn') ?? false;
  }

  void _navigateToNextPage() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => LoginScreen(),
        transitionDuration: Duration(milliseconds: 800),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
      ),
    );
    
    if (!isLoggedIn) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    } else {
      Navigator.pushNamedAndRemoveUntil(context, '/navbar', (route) => false);
    }
    
  }

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LocalizationProvider>(context);

    return Scaffold(
      backgroundColor:
          themeProvider.isDarkMode ? darkBackgroundColor : lightBackgroundColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: themeProvider.isDarkMode
                ? [darkSurfaceColor, darkBackgroundColor]
                : [lightSurfaceColor, lightBackgroundColor],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 2),
                _buildAnimatedLogo(themeProvider),
                SizedBox(height: 40),
                _buildAnimatedText(themeProvider, languageProvider),
                SizedBox(height: 60),
                _buildAnimatedProgress(themeProvider, languageProvider),
                Spacer(flex: 3),
                _buildFooter(themeProvider, languageProvider),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimatedLogo(ThemeProvider themeProvider) {
    return AnimatedBuilder(
      animation: _logoController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _logoFadeAnimation,
          child: ScaleTransition(
            scale: _logoScaleAnimation,
            child: Container(
              width: 130,
              height: 130,
              child: (themeProvider.isDarkMode == false)
                  ? Image.asset(
                      AppConstants.logo,
                      height: 50,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.palette_outlined,
                          size: 100,
                          color: primaryColor,
                        );
                      },
                    )
                  : Image.asset(
                      AppConstants.logo,
                      height: 50,
                      color: whiteColor,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.palette_outlined,
                          size: 100,
                          color: primaryColor,
                        );
                      },
                    ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedText(
      ThemeProvider themeProvider, LocalizationProvider languageProvider) {
    final localizations = AppLocalizations.of(context)!;

    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _textFadeAnimation,
          child: SlideTransition(
            position: _textSlideAnimation,
            child: Column(
              children: [
                Text(
                  localizations.translate('appTitle'),
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2.0,
                    color: themeProvider.isDarkMode ? whiteColor : blackColor,
                    fontFamily: languageProvider.locale.languageCode == 'en'
                        ? 'Tajawal'
                        : 'Cairo',
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  localizations.translate('app_subtitle'),
                  style: TextStyle(
                    fontSize: 16,
                    color:
                        themeProvider.isDarkMode ? grayColor : lightGrayColor,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                    fontFamily: languageProvider.locale.languageCode == 'en'
                        ? 'Tajawal'
                        : 'Cairo',
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimatedProgress(
      ThemeProvider themeProvider, LocalizationProvider languageProvider) {
    final localizations = AppLocalizations.of(context)!;

    return AnimatedBuilder(
      animation: _progressController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _progressAnimation,
          child: Column(
            children: [
              SizedBox(
                width: 60,
                height: 60,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  valueColor: AlwaysStoppedAnimation<Color>(pinkColor),
                  backgroundColor: themeProvider.isDarkMode
                      ? darkSurfaceColor
                      : primaryColor,
                ),
              ),
              SizedBox(height: 16),
              Text(
                localizations.translate('loading'),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: themeProvider.isDarkMode ? whiteColor : blackColor,
                  fontFamily: languageProvider.locale.languageCode == 'en'
                      ? 'Tajawal'
                      : 'Cairo',
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFooter(
      ThemeProvider themeProvider, LocalizationProvider languageProvider) {
    final localizations = AppLocalizations.of(context)!;
    return AnimatedBuilder(
      animation: _textController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _textFadeAnimation,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: themeProvider.isDarkMode
                          ? grayColor
                          : blackColor.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    localizations.translate('powered_by_mada'),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: themeProvider.isDarkMode
                          ? grayColor
                          : blackColor.withOpacity(0.8),
                      fontFamily: languageProvider.locale.languageCode == 'en'
                          ? 'Tajawal'
                          : 'Cairo',
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: themeProvider.isDarkMode
                          ? grayColor
                          : blackColor.withOpacity(0.6),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
