import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class DropdownMenuInputWidget<T> extends StatelessWidget {
  final String hintText;
  final List<T> options;
  final T? selectedValue;
  final String Function(T) getDisplayValue;
  final void Function(T?) onChanged;
  final String? Function(T?)? validator;

  const DropdownMenuInputWidget({
    required this.hintText,
    required this.options,
    required this.getDisplayValue,
    required this.onChanged,
    this.validator,
    this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      decoration: BoxDecoration(
          color: themeProvider.isDarkMode == true
              ? darkBackgroundColor
              : whiteColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: grayColor.withOpacity(0.3),
            width: 1,
          )),
      height: 50,
      child: DropdownButtonFormField<T>(
        dropdownColor:
            themeProvider.isDarkMode == true ? lightBlackColor : whiteColor,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: grayColor,
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        ),
        icon: const Icon(Icons.keyboard_arrow_down_outlined, color: grayColor),
        value: selectedValue,
        items: options.map<DropdownMenuItem<T>>((T value) {
          return DropdownMenuItem<T>(
            value: value,
            child: Text(
              getDisplayValue(value),
              style: TextStyle(color: grayColor, fontSize: 14),
            ),
          );
        }).toList(),
        onChanged: onChanged,
        validator: validator != null ? (value) => validator!(value) : null,
      ),
    );
  }
}
