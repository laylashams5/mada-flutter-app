import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';

class CustomButtonWidget extends StatelessWidget {
  final double? width;
  final String? label;
  final IconData? icon;
  final Widget? img;
  final IconData? anotherIcon;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color disabledBackgroundColor;
  final Color? textColor;
  final double? textSize;
  final Color? anotherIconColor;
  final Color? borderColor;
  final FontWeight? textBold;
  const CustomButtonWidget({
    super.key,
    this.width,
    this.label,
    this.icon,
    this.img,
    this.anotherIcon,
    required this.onPressed,
    this.textColor,
    this.anotherIconColor,
    required this.backgroundColor,
    this.disabledBackgroundColor = withoutColor,
    this.textSize = 16.0,
    this.textBold = FontWeight.w400,
    this.borderColor = withoutColor,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = onPressed == null;
    return SizedBox(
      height: 45.0,
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isDisabled ? disabledBackgroundColor : backgroundColor,
          foregroundColor: isDisabled ? disabledBackgroundColor : textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
            side: BorderSide(color: borderColor ?? withoutColor, width: 0.5),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          elevation: 0,
        ).copyWith(
          overlayColor: WidgetStateProperty.all(withoutColor),
          splashFactory: NoSplash.splashFactory,
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null)
              Icon(icon, color: isDisabled ? grayColor : textColor, size: 24),
            if (img != null)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: img,
              ),
            if (img != null || icon != null) const SizedBox(width: 10),
            if(label!='' || label !=null)
            Text(
              label??'',
              style: TextStyle(
                fontSize: textSize,
                color: isDisabled ? grayColor : textColor,
                fontWeight: textBold,
                fontFamily: 'Cairo',
              ),
            ),
            if (anotherIcon != null)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Icon(anotherIcon, color: anotherIconColor, size: 24),
              ),
          ],
        ),
      ),
    );
  }
}
