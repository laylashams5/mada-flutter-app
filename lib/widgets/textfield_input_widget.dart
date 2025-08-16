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
        EdgeInsets.symmetric(vertical: 12, horizontal: 12);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color:themeProvider.isDarkMode ? darkBackgroundColor :accentColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: isPasswordField ? obscureText : false,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: grayColor,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: textFieldPadding,
          prefix: perIcon != null ? Icon(perIcon, color: grayColor) : null,
          suffixIcon: isPasswordField
              ? IconButton(
                  icon: Icon(
                    obscureText ? Icons.lock_outline : Icons.lock_open_outlined,
                    color: grayColor,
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
