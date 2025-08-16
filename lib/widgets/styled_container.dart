import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class StyledContainer extends StatelessWidget {
  final Widget child;
  final double minHeight;
  final double maxHeightFactor;

  const StyledContainer({
    Key? key,
    required this.child,
    this.minHeight = 300.0,
    this.maxHeightFactor = 0.67,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color:themeProvider.isDarkMode ==true? blackColorDark : whitegreyColor,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(width: 1, color: accentColor),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      margin: const EdgeInsets.only(top: 20, bottom: 20),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: minHeight,
          maxHeight: MediaQuery.of(context).size.height * maxHeightFactor,
        ),
        child: child,
      ),
    );
  }
}
