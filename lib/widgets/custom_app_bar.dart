import 'package:flutter/material.dart';
import 'package:mada/localization/localization_provider.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget titleText;
  final Color backgroundColor;
  final Color bottomBorderColor;
  final Function onBackPress;
  final IconData? icon;
  final IconData? rightIcon;
  final Function? onRightIconPress;
  final PreferredSizeWidget? bottom;
  final double? toolbarHeight;
  final Color? iconColor;

  CustomAppBar(
      {Key? key,
      required this.titleText,
      required this.backgroundColor,
      required this.bottomBorderColor,
      required this.onBackPress,
      this.bottom,
      this.icon,
      this.rightIcon,
      this.toolbarHeight,
      this.onRightIconPress,
      this.iconColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localizationProvider = Provider.of<LocalizationProvider>(context);
    return AppBar(
      backgroundColor:
          themeProvider.isDarkMode == true ? blackColor : backgroundColor,
      toolbarHeight: toolbarHeight,
      scrolledUnderElevation: 0,
      leading: (icon != null)
          ? IconButton(
              icon: Icon(
                icon,
                size: 18,
                color: iconColor,
              ),
              onPressed: () => onBackPress(),
            )
          : null,
      title: titleText,
      centerTitle: true,
      actions: [
        // Padding(
        //   padding: const EdgeInsets.only(right: 8.0),
        //   child: ConnectivityStatusIndicator(),
        // ),
        if (rightIcon != null && onRightIconPress != null)
          IconButton(
            icon: Icon(rightIcon, size: 22, color: iconColor),
            onPressed: () => onRightIconPress!(),
          ),
      ],
      bottom: bottom ??
          PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Container(
              color: bottomBorderColor,
              height: 0.3,
            ),
          ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
      (toolbarHeight ?? kToolbarHeight) + (bottom?.preferredSize.height ?? 0));
}
