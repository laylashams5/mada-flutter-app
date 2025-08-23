import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'localization_provider.dart';

class LocalizationHelper {
  static bool isArabic(BuildContext context) {
    try {
      final provider =
          Provider.of<LocalizationProvider>(context, listen: false);
      return provider.locale.languageCode == 'ar';
    } catch (e) {
      return Localizations.localeOf(context).languageCode == 'ar';
    }
  }
}
