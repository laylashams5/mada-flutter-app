import 'package:flutter/material.dart';
import 'package:mada/widgets/connectivity_alert_widget.dart';

class ConnectivityOverlayWidget extends StatelessWidget {
  final Widget child;

  const ConnectivityOverlayWidget({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        const ConnectivityAlertWidget(),
      ],
    );
  }
}
