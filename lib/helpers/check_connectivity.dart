import 'package:connectivity_plus/connectivity_plus.dart';

Future<bool> isInternetConnected() async {
  var connectivityResult = await Connectivity().checkConnectivity();
  return connectivityResult.isNotEmpty && !connectivityResult.contains(ConnectivityResult.none);
}
