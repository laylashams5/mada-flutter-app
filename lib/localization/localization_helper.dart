import 'package:flutter/material.dart';

import 'app_localizations.dart';

class LocalizationHelper {
  static String getString(BuildContext context, String key) {
    return AppLocalizations.of(context)?.translate(key) ?? key;
  }

  static bool isArabic(BuildContext context) {
    return Localizations.localeOf(context).languageCode == 'ar';
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static TextDirection getTextDirection(BuildContext context) {
    return isArabic(context) ? TextDirection.rtl : TextDirection.ltr;
  }
  static TextAlign getTextAlign(BuildContext context) {
    return isArabic(context) ? TextAlign.right : TextAlign.left;
  }
  static Alignment getAlignment(BuildContext context) {
    return isArabic(context) ? Alignment.centerRight : Alignment.centerLeft;
  }

  static CrossAxisAlignment getCrossAxisAlignment(BuildContext context) {
    return isArabic(context) ? CrossAxisAlignment.start : CrossAxisAlignment.end;
  }

  static MainAxisAlignment getMainAxisAlignment(BuildContext context) {
    return isArabic(context) ? MainAxisAlignment.start : MainAxisAlignment.end;
  }
}