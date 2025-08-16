import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/theme/app_theme.dart';

class OrDividerWidget extends StatelessWidget {
  final Color? lineColor;
  final double? lineHeight;
  final Color? textColor;

  const OrDividerWidget({
    Key? key,
    this.lineColor = grayColor,
    this.lineHeight = 1.0,
    this.textColor = lightBlackColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 10.0),
            child: Divider(
              color: lineColor,
              height: lineHeight,
              thickness: 0.2,
            ),
          ),
        ),
        Text(
          AppLocalizations.of(context)!.translate('or'),
          style: TextStyle(
              color: textColor, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(left: 10.0),
            child: Divider(
              color: lineColor,
              height: lineHeight,
              thickness: 0.2,
            ),
          ),
        ),
      ],
    );
  }
}
