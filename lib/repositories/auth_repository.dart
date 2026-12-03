import 'dart:convert';
import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/api_endpoints.dart';
import '../core/helper/otp_sms_autofill.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';

class UserProfileModel {
  const UserProfileModel({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.kycVerified,
  });

  final String id;
  final String fullName;
  final String phoneNumber;
  final String email;
  final bool kycVerified;

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id']?.toString() ?? '',
      fullName: (json['user_name'] ?? json['full_name'] ?? '').toString(),
      phoneNumber: (json['phone_no'] ?? json['phone_number'] ?? '').toString(),
      email: (json['user_email'] ?? json['email'] ?? '').toString(),
      kycVerified: json['kyc_verified'] ?? false,
    );
  }
}

class AuthRepository {
  AuthRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  Future<bool> sendOtp(String phoneNumber) async {
    try {
      await OtpSmsAutofill.instance.startListening();
      final response = await _dio.post(
        ApiEndpoints.sendOtp,
        data: {'phone_no': phoneNumber},
      );
      final responseData = response.data;
      if (responseData is Map && responseData.containsKey('status')) {
        final status = responseData['status'];
        if (status != 200 && status != '200' && status != true) {
          throw ApiException(responseData);
        }
      }
      return response.statusCode == 200 || response.statusCode == 201;
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  Future<UserProfileModel> verifyOtp({
    required String phoneNumber,
    required String otp,
  }) async {
    final data = await verifyOtpResponse(phoneNumber: phoneNumber, otp: otp);
    final userDetails = _userDetails(data);
    return UserProfileModel.fromJson(userDetails);
  }

  Future<Map<String, dynamic>> verifyOtpResponse({
    required String phoneNumber,
    required String otp,
  }) async {
    developer.log('OTP verification request started', name: 'AUTH_API');
    try {
      final response = await _dio.post(
        ApiEndpoints.verifyOtp,
        data: {'phone_no': phoneNumber, 'otp': otp},
      );

      final raw = response.data;
      if (raw is! Map) {
        developer.log(
          'OTP verification returned an unexpected response format',
          name: 'AUTH_API',
          error: response.statusCode,
        );
        throw ApiException('Unexpected response from OTP verification.');
      }
      final data = Map<String, dynamic>.from(raw);
      final status = data['status'];
      developer.log(
        'OTP verification response received '
        '(HTTP ${response.statusCode}, API status: $status)',
        name: 'AUTH_API',
      );
      if (status != 200 && status != '200' && status != true) {
        developer.log(
          'OTP verification was rejected',
          name: 'AUTH_API',
          error: status,
        );
        throw ApiException(data);
      }

      final token =
          data['token']?.toString() ?? data['access_token']?.toString() ?? '';
      final refreshToken = data['refresh_token']?.toString() ?? '';
      final userDetails = _userDetails(data);

      if (token.isNotEmpty) {
        ApiClient.instance.setTokens(
          accessToken: token,
          refreshToken: refreshToken,
        );
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        'phoneNo',
        _stringOrDefault(
          userDetails['phone_no'] ?? userDetails['phone_number'],
          phoneNumber,
        ),
      );
      final email = userDetails['user_email'] ?? userDetails['email'];
      if (email != null) {
        await prefs.setString('user_email', email.toString());
      }
      final name =
          userDetails['user_name'] ??
          userDetails['full_name'] ??
          userDetails['name'];
      if (name != null) {
        await prefs.setString('user_name', name.toString());
      }
      await prefs.setString('user', jsonEncode(userDetails));
      if (token.isEmpty) {
        throw ApiException(
          'OTP verification response did not include a token.',
        );
      }
      await prefs.setString('accessToken', token);
      if (refreshToken.isNotEmpty) {
        await prefs.setString('refreshToken', refreshToken);
      } else {
        await prefs.remove('refreshToken');
      }

      developer.log(
        'OTP verification succeeded; session details saved',
        name: 'AUTH_API',
      );
      return data;
    } on DioException catch (e) {
      developer.log(
        'OTP verification request failed',
        name: 'AUTH_API',
        error: 'type=${e.type}, httpStatus=${e.response?.statusCode}',
      );
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  Map<String, dynamic> _userDetails(Map<String, dynamic> data) {
    final rawUser = data['user_details'] ?? data['user'];
    if (rawUser is List && rawUser.isNotEmpty && rawUser.first is Map) {
      return Map<String, dynamic>.from(rawUser.first as Map);
    }
    if (rawUser is Map) {
      return Map<String, dynamic>.from(rawUser);
    }
    return data;
  }

  String _stringOrDefault(Object? value, String fallback) {
    final result = value?.toString();
    return result == null || result.isEmpty ? fallback : result;
  }
}
