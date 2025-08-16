import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHelper {
  static Future<bool> isInternetConnected() async {
    try {
      // التحقق من حالة الاتصال
      var connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult.isEmpty || connectivityResult.contains(ConnectivityResult.none)) {
        return false;
      }

      // اختبار الاتصال الفعلي بالإنترنت
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> hasActiveConnection() async {
    try {
      // التحقق من الاتصال بالإنترنت
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  static Future<List<ConnectivityResult>> getConnectivityStatus() async {
    return await Connectivity().checkConnectivity();
  }
} 