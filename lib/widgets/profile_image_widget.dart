import 'dart:io';
import 'package:flutter/material.dart';
import 'package:mada/helpers/app_constants.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/theme/theme_provider.dart';
import 'package:provider/provider.dart';

class ProfileImageWidget extends StatelessWidget {
  final String? image;
  final IconData? icon;
  final double? width;
  final double? height;
  final Function()? onTapCameraButton;

  const ProfileImageWidget({
    super.key,
    this.icon,
    this.image,
    this.width = 100,
    this.height = 100,
    required this.onTapCameraButton,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isNetworkImage = image != null && Uri.parse(image!).isAbsolute;

    return Container(
      margin: const EdgeInsets.only(top: 10.0),
      alignment: Alignment.topCenter,
      width: MediaQuery.of(context).size.width,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            padding: EdgeInsets.zero,
            child: (image != null && image!.isNotEmpty)
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(100.0),
                    child: isNetworkImage
                        ? Image.network(
                            image!,
                            width: width,
                            height: height,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                AppConstants.profile,
                                width: width,
                                height: height,
                                fit: BoxFit.fill,
                              );
                            },
                          )
                        : Image.file(
                            File(image!),
                            width: width,
                            height: height,
                            fit: BoxFit.fill,
                          ),
                  )
                : Center(
                    child: Icon(
                      Icons.person_pin,
                      size: 100,
                      color: themeProvider.isDarkMode == true
                          ? whitegreyColor
                          : lightBlackColor,
                    ),
                  ),
          ),
          if (icon != null)
            Positioned(
              right: 0.0,
              left: 0.0,
              top: 70.0,
              child: SizedBox(
                height: 40,
                child: FloatingActionButton(
                  shape: const CircleBorder(
                      side: BorderSide(width: 3, color: whiteColor)),
                  backgroundColor: secondaryColor,
                  onPressed: onTapCameraButton,
                  child: Icon(
                    icon!,
                    size: 20,
                    color: whiteColor,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
