import 'package:device_preview/device_preview.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mada/localization/localization_provider.dart';
import 'package:mada/screens/auth/edit_profile_screen.dart';
import 'package:mada/screens/auth/login_screen.dart';
import 'package:mada/screens/auth/reset_password_screen.dart';
import 'package:mada/screens/home/home_screen.dart';
import 'package:mada/screens/home/navbar_screen.dart';
import 'package:mada/screens/intro/splash_screen.dart';
import 'package:mada/screens/intro/welcome_screen.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:mada/widgets/connectivity_alert_widget.dart';
import 'package:provider/provider.dart';

import 'localization/app_localizations.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localizationProvider = Provider.of<LocalizationProvider>(context);
    final locale = localizationProvider.locale;
    String fontFamily =
        localizationProvider.locale.languageCode == 'ar' ? 'Cairo' : 'Cairo';

    ThemeData buildThemeData(ThemeData baseTheme) {
      return baseTheme.copyWith(
        textTheme: baseTheme.textTheme.apply(
          fontFamily: fontFamily,
        ),
      );
    }

    return MaterialApp(
      title: 'Mada',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      theme: buildThemeData(themeProvider.currentTheme),
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: locale,
      supportedLocales: LocalizationProvider.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate,
      ],
      home: Scaffold(
        body: Stack(
          children: [
            SplashScreen(),
            const ConnectivityAlertWidget(),
          ],
        ),
      ),
      builder: DevicePreview.appBuilder,
      routes: {
        '/welcome': (context) => WelcomeScreen(),
        '/login': (context) => LoginScreen(),
        '/edit-profile': (context) => EditProfileScreen(),
        '/reset-password': (context) => ResetPasswordScreen(
              email: '',
              verificationCode: '',
            ),
        '/navbar': (context) => NavbarScreen(),
        '/home': (context) => HomeScreen()
      },
    );
  }
}
