import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/api_endpoints.dart';
import 'api_exception.dart';

class ApiService {
  ApiService._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 90),
        sendTimeout: const Duration(seconds: 90),
        headers: {'Accept': 'application/json'},
      ),
    );

    // Automatically attach Bearer token if saved in SharedPreferences
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final prefs = await SharedPreferences.getInstance();
          final token = prefs.getString('accessToken');
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );
  }

  static final ApiService instance = ApiService._internal();
  late final Dio _dio;

  Future<Map<String, dynamic>> _post(
    String endpoint,
    dynamic data, {
    bool isMultipart = false,
    ProgressCallback? onSendProgress,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: data,
        options: Options(
          contentType: isMultipart ? 'multipart/form-data' : null,
        ),
        onSendProgress: onSendProgress,
      );

      final responseData = response.data;
      if (responseData is Map<String, dynamic>) {
        return responseData;
      } else if (responseData is String) {
        return jsonDecode(responseData) as Map<String, dynamic>;
      }
      return {'data': responseData};
    } on DioException catch (err) {
      if (err.type == DioExceptionType.connectionTimeout ||
          err.type == DioExceptionType.sendTimeout ||
          err.type == DioExceptionType.receiveTimeout) {
        throw ApiException(
          'Request timed out. Please check your internet connection.',
          err.response?.statusCode,
        );
      }

      if (err.response == null) {
        throw ApiException(
          'Network error. Please check your internet connection.',
        );
      }

      final data = err.response?.data;
      throw ApiException(
        data is Map<String, dynamic> ? (data['errors'] ?? data) : data,
        err.response?.statusCode,
      );
    } catch (e) {
      throw ApiException(e.toString());
    }
  }

  // ==================== AUTH ENDPOINTS ====================
  Future<Map<String, dynamic>> sendOtp(dynamic formData) =>
      _post(ApiEndpoints.sendOtp, formData);

  Future<Map<String, dynamic>> verifyOtp(dynamic formData) async {
    final data = await _post(ApiEndpoints.verifyOtp, formData);

    if (data['status'] == true) {
      final prefs = await SharedPreferences.getInstance();
      final userDetails = data['user_details'];
      if (userDetails is List && userDetails.isNotEmpty) {
        await prefs.setString('user', jsonEncode(userDetails[0]));
      }
      if (data['token'] != null) {
        await prefs.setString('accessToken', data['token'].toString());
      }
    }
    return data;
  }

  // ==================== LOAN & PROFILE ENDPOINTS ====================
  Future<Map<String, dynamic>> personalDetails(dynamic formData) =>
      _post(ApiEndpoints.personalDetails, formData);
}
