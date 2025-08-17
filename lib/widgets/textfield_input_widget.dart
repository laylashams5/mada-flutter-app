import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class TextfieldInputWidget extends StatelessWidget {
  final String hintText;
  final IconData? perIcon;
  final IconData? icon;
  final TextEditingController controller;
  final bool isPasswordField;
  final bool obscureText;
  final Function()? toggleVisibility;
  final TextInputType keyboardType;
  final int maxLines;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;

  const TextfieldInputWidget(
      {required this.hintText,
      this.perIcon,
      this.icon,
      required this.controller,
      this.isPasswordField = false,
      this.obscureText = false,
      this.toggleVisibility,
      this.keyboardType = TextInputType.text,
      this.maxLines = 1,
      this.onChanged,
      this.validator});

  @override
  Widget build(BuildContext context) {
    const EdgeInsets textFieldPadding =
        EdgeInsets.symmetric(vertical: 8, horizontal: 8);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color: themeProvider.isDarkMode ? darkBackgroundColor : whiteColor,
        borderRadius: BorderRadius.circular(8),        border: Border.all(
          color: grayColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: isPasswordField ? obscureText : false,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle:  TextStyle(
            color: grayColor.withOpacity(0.7),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: textFieldPadding,
          prefix: perIcon != null ? Icon(perIcon, color: grayColor) : null,
          suffixIcon: isPasswordField
              ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: lightBlackColor.withOpacity(0.7),
                  ),
                  onPressed: toggleVisibility,
                )
              : Icon(icon, color: grayColor),
        ),
        maxLines: maxLines,
        onChanged: onChanged,
      ),
    );
  }
}
