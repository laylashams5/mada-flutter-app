import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFFce3357);
const Color secondaryColor = Color(0xFF8CCB9B);
const Color darksecondaryColor = Color(0xFF527B5B);
const Color blackColorDark = Color(0xFF343B4A);
const Color blueColor = Color(0xFF3b5999);
const Color pinkColor = Color(0xFFea5f89);
const Color greenColor = Color(0xFF34C366);
const Color darkGreenColor = Color(0xFF194518);
const Color purpleColor = Color(0xFF5D3ED5);
const Color darkPurpleColor = Color(0xFF3B2A8C);
const Color redColor = Color(0xFFF23D14);
const Color yellowColor = Color(0xFFf3bc00);
const Color orangeColor = Color(0xFFEB5A0C);
const Color lightOrangeColor = Color(0xFFFFE3C9);
const Color grayColor = Color(0xFFa0a0a0);
const Color lightGrayColor = Color(0xFF8C8C8C);
const Color accentColor = Color(0xFFeeeeee);
const Color whiteColor = Color(0xFFFFFFFF);
const Color whitegreyColor = Color(0xFFFBFBFB);
const Color blackColor = Color(0xFF000000);
const Color lightBlackColor = Color(0xFF33363F);
const Color lightgreyColor = Color(0xFFcccccc);
const Color withoutColor = Colors.transparent;
const Color backgroundColor = lightBackgroundColor;
const Color surfaceColor = lightSurfaceColor;
const Color cardColor = lightCardColor;

// Text Colors
const Color textPrimaryColor = lightTextPrimary;
const Color textSecondaryColor = lightTextSecondary;
const Color textLightColor = lightTextSecondary;

// Status Colors
const Color successColor = greenColor;
const Color errorColor = redColor;
const Color warningColor = yellowColor;
const Color infoColor = blueColor;

// Border Colors
const Color borderColor = Color(0xFFE0E0E0);
const Color dividerColor = Color(0xFFE0E0E0);

// Shadow Colors
const Color shadowColor = Color(0x1A000000);
// Dark Mode Colors
const Color darkPrimaryColor = Color(0xFFce3357);
const Color darkSecondaryColor = Color(0xFF98d6a7);
const Color darkBackgroundColor = Color(0xFF121212);
const Color darkSurfaceColor = Color(0xFF1E1E1E);
const Color darkCardColor = Color(0xFF2C2C2C);

// Light Theme colors
const Color lightBackgroundColor = Color(0xFFFBFBFB);
const Color lightSurfaceColor = Color(0xFFFFFFFF);
const Color lightCardColor = Color(0xFFFFFFFF);

// Text colors for both themes
const Color lightTextPrimary = Color(0xFF000000);
const Color lightTextSecondary = Color(0xFF666666);
const Color darkTextPrimary = Color(0xFFFFFFFF);
const Color darkTextSecondary = Color(0xFFB3B3B3);

// Dynamic Colors Helper
class AppColors {
  Color getPrimaryColor(bool isDarkMode) {
    return isDarkMode ? darkPrimaryColor : primaryColor;
  }

  Color getBackgroundColor(bool isDarkMode) {
    return isDarkMode ? darkBackgroundColor : lightBackgroundColor;
  }

  Color getSurfaceColor(bool isDarkMode) {
    return isDarkMode ? darkSurfaceColor : lightSurfaceColor;
  }

  Color getCardColor(bool isDarkMode) {
    return isDarkMode ? darkCardColor : lightCardColor;
  }

  Color getTextPrimaryColor(bool isDarkMode) {
    return isDarkMode ? darkTextPrimary : lightTextPrimary;
  }

  Color getTextSecondaryColor(bool isDarkMode) {
    return isDarkMode ? darkTextSecondary : lightTextSecondary;
  }

  Color getIconColor(bool isDarkMode) {
    return isDarkMode ? darkTextPrimary : lightTextPrimary;
  }

  Color getBorderColor(bool isDarkMode) {
    return isDarkMode ? Color(0xFF3C3C3C) : Color(0xFFE0E0E0);
  }

  Color getShimmerBaseColor(bool isDarkMode) {
    return isDarkMode ? Color(0xFF2C2C2C) : whitegreyColor;
  }

  Color getShimmerHighlightColor(bool isDarkMode) {
    return isDarkMode ? Color(0xFF3C3C3C) : accentColor;
  }

  // Add new helper methods for checkout components
  Color getCheckoutCardColor(bool isDarkMode) {
    return isDarkMode ? darkCardColor : whiteColor;
  }

  Color getCheckoutHeaderColor(bool isDarkMode) {
    return isDarkMode
        ? darkSurfaceColor.withOpacity(0.3)
        : accentColor.withOpacity(0.05);
  }

  Color getCheckoutDividerColor(bool isDarkMode) {
    return isDarkMode ? Color(0xFF3C3C3C) : grayColor.withOpacity(0.3);
  }
}

final ThemeData lightTheme = ThemeData(
  primaryColor: primaryColor,
  brightness: Brightness.light,
  scaffoldBackgroundColor: lightBackgroundColor,
  cardColor: lightCardColor,
  appBarTheme: AppBarTheme(
    backgroundColor: lightSurfaceColor,
    foregroundColor: lightTextPrimary,
    elevation: 0,
    iconTheme: IconThemeData(color: lightTextPrimary),
  ),
  textTheme: TextTheme(
    displayLarge: TextStyle(color: lightTextPrimary),
    displayMedium: TextStyle(color: lightTextPrimary),
    bodyLarge: TextStyle(color: lightTextPrimary),
    bodyMedium: TextStyle(color: lightTextSecondary),
  ),
  iconTheme: IconThemeData(color: lightTextPrimary),
  dividerColor: Color(0xFFE0E0E0),
  colorScheme: ColorScheme.light(
    primary: primaryColor,
    secondary: secondaryColor,
    surface: lightSurfaceColor,
    background: lightBackgroundColor,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: lightTextPrimary,
    onBackground: lightTextPrimary,
  ),
);

final ThemeData darkTheme = ThemeData(
  primaryColor: darkPrimaryColor,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: darkBackgroundColor,
  cardColor: darkCardColor,
  appBarTheme: AppBarTheme(
    backgroundColor: darkSurfaceColor,
    foregroundColor: darkTextPrimary,
    elevation: 0,
    iconTheme: IconThemeData(color: darkTextPrimary),
  ),
  textTheme: TextTheme(
    displayLarge: TextStyle(color: darkTextPrimary),
    displayMedium: TextStyle(color: darkTextPrimary),
    bodyLarge: TextStyle(color: darkTextPrimary),
    bodyMedium: TextStyle(color: darkTextSecondary),
  ),
  iconTheme: IconThemeData(color: darkTextPrimary),
  dividerColor: Color(0xFF3C3C3C),
  colorScheme: ColorScheme.dark(
    primary: darkPrimaryColor,
    secondary: darkSecondaryColor,
    surface: darkSurfaceColor,
    background: darkBackgroundColor,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: darkTextPrimary,
    onBackground: darkTextPrimary,
  ),
);
