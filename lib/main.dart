import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:mada/helpers/shared_preferences.dart';
import 'package:mada/localization/localization_provider.dart';
import 'package:mada/my_app.dart';
import 'package:mada/providers/connectivity_provider.dart';
import 'package:mada/providers/profile_provider.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  // await PushNotificationHelper.initialized();gPaintSizeEnabled = false;
  await SharedPreferencesHelper.init();
  final isDarkMode = SharedPreferencesHelper.getBool('isDarkMode') ?? false;

  final selectedLanguage =
      SharedPreferencesHelper.loadString('selectedLanguage') ?? 'ar';
  runApp(DevicePreview(
      enabled: false,
      builder: (context) => MultiProvider(providers: [
    ChangeNotifierProvider(
        create: (_) => ThemeProvider(isDarkMode: isDarkMode)),
    ChangeNotifierProvider(
        create: (_) => LocalizationProvider(selectedLanguage)),
    ChangeNotifierProvider(create: (_) => ProfileProvider()),
    ChangeNotifierProvider(create: (_) => ConnectivityProvider()),
  ], child: const MyApp())));
}
