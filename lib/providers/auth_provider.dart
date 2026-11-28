import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/network/api_client.dart';
import '../repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthRepository? repository})
    : _repository = repository ?? AuthRepository();

  final AuthRepository _repository;

  UserProfileModel? _user;
  bool _isLoading = false;
  bool _otpSent = false;
  String? _errorMessage;

  // Getters
  UserProfileModel? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  bool get otpSent => _otpSent;
  String? get errorMessage => _errorMessage;

  Future<bool> sendOtp(String phoneNumber) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _otpSent = await _repository.sendOtp(phoneNumber);
      return _otpSent;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _repository.verifyOtp(phoneNumber: phoneNumber, otp: otp);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    _otpSent = false;
    ApiClient.instance.setTokens(accessToken: '', refreshToken: '');

    final preferences = await SharedPreferences.getInstance();
    await preferences.remove('accessToken');
    await preferences.remove('refreshToken');
    await preferences.remove('phoneNo');
    await preferences.remove('user');
    await preferences.remove('user_name');
    await preferences.remove('user_email');

    notifyListeners();
  }
}
