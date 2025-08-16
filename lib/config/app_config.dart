class AppConfig {
  // App Information
  static const String appName = 'MADA';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Mobile Application Development App';
  
  // API Configuration
  static const String baseUrl = 'https://api.mada.com';
  static const String apiVersion = '/v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultRadius = 12.0;
  static const double smallRadius = 8.0;
  static const double largeRadius = 16.0;
  
  // Screen Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;
  
  // Validation Rules
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 50;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 20;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Configuration
  static const Duration cacheTimeout = Duration(hours: 1);
  static const int maxCacheSize = 100;
  
  // Feature Flags
  static const bool enableDarkMode = true;
  static const bool enableBiometrics = true;
  static const bool enablePushNotifications = true;
  static const bool enableAnalytics = true;
  
  // Social Media Links
  static const String websiteUrl = 'https://mada.com';
  static const String supportEmail = 'support@mada.com';
  static const String privacyPolicyUrl = 'https://mada.com/privacy';
  static const String termsOfServiceUrl = 'https://mada.com/terms';
} 