import 'package:flutter/material.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:shimmer/shimmer.dart';

Widget UserShimmerWidget(
    double screenWidth, double verticalPadding, double horizontalPadding) {
  return Shimmer.fromColors(
    baseColor: whitegreyColor,
    highlightColor: accentColor,
    child: Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding:
          EdgeInsets.symmetric(vertical: screenWidth * 0.01, horizontal: 13),
      decoration: BoxDecoration(
          border: Border.all(width: 2, color: accentColor),
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: whitegreyColor,
            highlightColor: accentColor,
            child: Container(
              width: screenWidth * 0.5,
              height: 20,
              decoration: BoxDecoration(
                  color: whiteColor, borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 8),
          Shimmer.fromColors(
            baseColor: whitegreyColor,
            highlightColor: accentColor,
            child: Container(
              width: screenWidth * 0.4,
              height: 20,
              decoration: BoxDecoration(
                  color: whiteColor, borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    ),
  );
}
