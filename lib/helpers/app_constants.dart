import 'dart:io';

class AppConstants {
  static const String appName = "Support Services Management";
  static const String appVersion = '1.0.0';
  static const String logo = 'assets/imgs/logo.png';
  static const String splashLogo = 'assets/imgs/splash-logo.png';
  static const String profile = 'assets/imgs/profile.png';
  static String bannerAdID = Platform.isAndroid
      ? "ca-app-pub-6528985355582698/8195678074"
      : "ca-app-pub-6528985355582698/2442380837";
  static String interstitialAdID = Platform.isAndroid
      ? "ca-app-pub-6528985355582698/9766337084"
      : "ca-app-pub-6528985355582698/8836398794";
  static String nativeAdID = Platform.isAndroid
      ? "ca-app-pub-6528985355582698/1280033867"
      : "ca-app-pub-6528985355582698/1089296325";
  static String rewardedAdID = Platform.isAndroid
    ? "ca-app-pub-6528985355582698/3715459666"
    : "ca-app-pub-6528985355582698/3173384249";
}
