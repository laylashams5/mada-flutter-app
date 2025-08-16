import 'package:flutter/material.dart';
import 'package:mada/providers/connectivity_provider.dart';
import 'package:mada/theme/app_theme.dart';
import 'package:provider/provider.dart';

class ConnectivityStatusIndicator extends StatelessWidget {
  const ConnectivityStatusIndicator({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityProvider>(
      builder: (context, connectivityProvider, child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: connectivityProvider.isConnected ? 0 : 12,
          height: 12,
          decoration: BoxDecoration(
            color: connectivityProvider.isConnected ? withoutColor : redColor,
            shape: BoxShape.circle,
            border: connectivityProvider.isConnected
                ? null
                : Border.all(color: whiteColor, width: 0.1),
          ),
          child: connectivityProvider.isConnected
              ? null
              : const Icon(
                  Icons.wifi_off_outlined,
                  color: whiteColor,
                  size: 8,
                ),
        );
      },
    );
  }
}
