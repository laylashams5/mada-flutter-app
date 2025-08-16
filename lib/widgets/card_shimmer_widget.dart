import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

Widget CardShimmerWidget(BuildContext context) {
  final themeProvider = Provider.of<ThemeProvider>(context);
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
    child: Card(
      color: themeProvider.isDarkMode == true ? lightBlackColor : accentColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: ListTile(
        leading: Shimmer.fromColors(
          baseColor: grayColor,
          highlightColor: accentColor,
          child: const CircleAvatar(
            backgroundColor: whiteColor,
            child: Icon(Icons.build_outlined, color: grayColor),
          ),
        ),
        title: Shimmer.fromColors(
          baseColor: grayColor,
          highlightColor: accentColor,
          child: Container(
            height: 10.0,
            color: whiteColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Shimmer.fromColors(
              baseColor: grayColor,
              highlightColor: accentColor,
              child: Container(
                height: 10.0,
                color: whiteColor,
                margin: const EdgeInsets.only(top: 8.0, bottom: 4.0),
              ),
            ),
            Shimmer.fromColors(
              baseColor: grayColor,
              highlightColor: accentColor,
              child: Container(
                height: 10.0,
                color: whiteColor,
                margin: const EdgeInsets.only(bottom: 4.0),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
