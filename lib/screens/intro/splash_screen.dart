import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _progressAnimation;
  late AnimationController _progressController;
  late AnimationController _textController;
  late Animation<double> _textFadeAnimation;
  late Animation<Offset> _textSlideAnimation;

  @override
  void dispose() {
    _logoController.dispose();
    _textController.dispose();
    _progressController.dispose();
    super.dispose();
  }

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
                  ? SvgPicture.asset(
                      AppConstants.splashLogo,
                      height: 50,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.photo_outlined,
                          size: 100,
                          color: primaryColor,
                        );
                      },
                    )
                  : SvgPicture.asset(
                      AppConstants.splashLogo,
                      height: 50,
                      color: whiteColor,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.photo_outlined,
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
                width: 50,
                height: 50,
                child: CircularProgressIndicator(
                  strokeWidth: 6,
                  valueColor: AlwaysStoppedAnimation<Color>(secondaryColor),
                  backgroundColor: themeProvider.isDarkMode
                      ? darkSurfaceColor
                      : primaryColor.withOpacity(0.2),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LocalizationProvider>(context);

    return Scaffold(
        backgroundColor: themeProvider.isDarkMode
            ? darkBackgroundColor
            : lightBackgroundColor,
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
            child: Column(
              children: [
                Spacer(flex: 4),
                Center(
                  child: Column(
                    children: [
                      _buildAnimatedProgress(themeProvider, languageProvider),
                      SizedBox(height: 60),
                      _buildAnimatedLogo(themeProvider),
                    ],
                  ),
                ),
                SizedBox(height: 80),
              ],
            ),
          ),
        ));
  }
}
