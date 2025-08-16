import 'package:flutter/material.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:mada/widgets/custom_button_widget.dart';

class DialogHelper {
  void showErrorMessage(BuildContext context, errorMessage) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          elevation: 0,
          contentPadding: EdgeInsets.zero,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          content: Container(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const SizedBox(height: 15.0),
                Text(
                  errorMessage,
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20.0),
                CustomButtonWidget(
                    anotherIcon: Icons.check,
                    anotherIconColor: whiteColor,
                    width: MediaQuery.of(context).size.width * 0.5,
                    label: AppLocalizations.of(context)!.translate('ok'),
                    textColor: whiteColor,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    backgroundColor: redColor),
                const SizedBox(height: 25.0),
              ],
            ),
          ),
        );
      },
    );
  }

  void showSuccessMessage(BuildContext context, successMessage) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          contentPadding: EdgeInsets.zero,
          elevation: 0,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          content: Container(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const SizedBox(height: 15.0),
                  Text(
                    successMessage,
                    style: const TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20.0),
                  CustomButtonWidget(
                      anotherIcon: Icons.check,
                      width: MediaQuery.of(context).size.width * 0.5,
                      label: AppLocalizations.of(context)!.translate('ok'),
                      anotherIconColor: whiteColor,
                      textColor: whiteColor,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      backgroundColor: secondaryColor),
                  const SizedBox(height: 25.0),
                ],
              )),
        );
      },
    );
  }

  static Future<void> confirmAction({
    required BuildContext context,
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          elevation: 0,
          title: Text(title),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(message),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(backgroundColor: greenColor),
              onPressed: () {
                Navigator.of(context).pop();
                onConfirm();
              },
              child: Text(
                AppLocalizations.of(context)!.translate('confirm'),
                style: const TextStyle(color: whiteColor),
              ),
            ),
            TextButton(
              style: TextButton.styleFrom(backgroundColor: redColor),
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                AppLocalizations.of(context)!.translate('cancel'),
                style: const TextStyle(color: whiteColor),
              ),
            ),
          ],
        );
      },
    );
  }
}
