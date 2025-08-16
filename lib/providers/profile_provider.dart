import 'package:flutter/material.dart';
import 'package:mada/helpers/check_connectivity.dart';
import 'package:mada/helpers/dialog_helper.dart';
import 'package:mada/helpers/shared_preferences.dart';
import 'package:mada/localization/app_localizations.dart';
import 'package:mada/localization/localization_provider.dart';
import 'package:mada/models/user_model.dart';
import 'package:mada/services/api_service.dart';
import 'package:provider/provider.dart';

class ProfileProvider extends ChangeNotifier {
  Map<String, dynamic>? _userInfo;
  bool _isLoading = false;
  bool _isInitialized = false;
  DateTime? _lastLoadedTime;

  // Cache duration: 15 minutes (shorter than categories since user data changes more frequently)
  static const Duration _cacheDuration = Duration(minutes: 15);

  ApiService apiService = ApiService();

  Map<String, dynamic>? get userInfo => _userInfo;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  DateTime? get lastLoadedTime => _lastLoadedTime;

  // Check if cache is still valid
  bool get isCacheValid {
    if (_lastLoadedTime == null) return false;
    return DateTime.now().difference(_lastLoadedTime!) < _cacheDuration;
  }

  Future<void> loadUserProfile(BuildContext context) async {
    // If cache is still valid and already loaded, don't load again
    if (isCacheValid && _isInitialized && _userInfo != null) {
      debugPrint(
          '📦 Using cached user profile (valid for ${_cacheDuration.inMinutes} minutes)');
      return;
    }

    // If currently loading, don't start another request
    if (_isLoading) {
      debugPrint('⏳ User profile already loading, skipping...');
      return;
    }

    _isLoading = true;
    notifyListeners();

    final token = SharedPreferencesHelper.loadString('token');
    if (token == null || token.isEmpty) {
      debugPrint('❌ No auth token found, skipping profile load');
      _isLoading = false;
      _isInitialized = true;
      notifyListeners();
      return;
    }

    bool isConnected = await isInternetConnected();
    if (!isConnected) {
      debugPrint('❌ No internet connection, showing error');
      DialogHelper().showErrorMessage(
          context, AppLocalizations.of(context)!.translate('nointernet'));
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      debugPrint('🔄 Loading user profile from API...');

      final languageProvider = context.read<LocalizationProvider>();
      final result = await apiService.getData(
        'user/profile',
        token,
        languageProvider.locale.languageCode,
      );

      if (result['success'] == true && result['data'] != null) {
        _userInfo = result['data'] as Map<String, dynamic>;
        _isInitialized = true;
        _lastLoadedTime = DateTime.now();

        debugPrint('✅ User profile loaded successfully');
      } else {
        String errorMsg = result['message'] ?? 'Unknown error';
        if (result['errors'] != null) {
          final errors = result['errors'] as Map<String, dynamic>;
          errors.forEach((key, value) {
            if (value is List && value.isNotEmpty) {
              errorMsg += '\n- ${value.first}';
            }
          });
        }

        debugPrint('❌ Failed to load user profile: $errorMsg');
        DialogHelper().showErrorMessage(context, errorMsg);
      }
    } catch (e) {
      debugPrint('❌ Error loading user profile: $e');
      DialogHelper().showErrorMessage(context,
          AppLocalizations.of(context)!.translate('profileupdatefailed'));
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Force refresh (ignores cache)
  Future<void> refreshUserProfile(BuildContext context) async {
    debugPrint('🔄 Force refreshing user profile...');
    _isInitialized = false;
    _lastLoadedTime = null;
    await loadUserProfile(context);
  }

  Future<void> updateUserProfile(Map<String, dynamic> newUserInfo) async {
    debugPrint('📝 Updating user profile...');
    _userInfo = newUserInfo;
    _lastLoadedTime = DateTime.now(); // Update cache time
    notifyListeners();
  }

  void resetUserProfile() {
    debugPrint('🗑️ Resetting user profile...');
    _userInfo = null;
    _isInitialized = false;
    _isLoading = false;
    _lastLoadedTime = null;
    notifyListeners();
  }

  User? getUserModel() {
    if (_userInfo == null) return null;
    return User.fromJson(_userInfo!);
  }

  // Get cache status for debugging
  String getCacheStatus() {
    if (_lastLoadedTime == null) return 'No cache';

    final age = DateTime.now().difference(_lastLoadedTime!);
    final remaining = _cacheDuration - age;

    if (remaining.isNegative) {
      return 'Cache expired (${age.inMinutes} minutes old)';
    } else {
      return 'Cache valid (${remaining.inMinutes} minutes remaining)';
    }
  }
}
