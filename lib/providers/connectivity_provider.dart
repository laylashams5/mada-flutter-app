import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

class ConnectivityProvider extends ChangeNotifier {
  bool _isConnected = true;
  bool _showAlert = false;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  bool get isConnected => _isConnected;
  bool get showAlert => _showAlert;

  ConnectivityProvider() {
    _initializeConnectivity();
  }

  void _initializeConnectivity() async {
    // التحقق من الحالة الأولية
    await _checkConnectivity();
    
    // مراقبة التغييرات في الاتصال
    _connectivitySubscription = Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      _updateConnectivityStatus(result);
    });
  }

  Future<void> _checkConnectivity() async {
    final result = await Connectivity().checkConnectivity();
    _updateConnectivityStatus(result);
  }

  void _updateConnectivityStatus(List<ConnectivityResult> result) {
    final wasConnected = _isConnected;
    _isConnected = result.isNotEmpty && !result.contains(ConnectivityResult.none);
    
    // إظهار التنبيه فقط عند فقدان الاتصال
    if (wasConnected && !_isConnected) {
      _showAlert = true;
      notifyListeners();
    }
    // إخفاء التنبيه عند عودة الاتصال
    else if (!wasConnected && _isConnected) {
      _showAlert = false;
      notifyListeners();
    }
  }

  void hideAlert() {
    _showAlert = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
} 