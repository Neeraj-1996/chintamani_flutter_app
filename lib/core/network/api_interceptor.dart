import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../constants/api_endpoints.dart';
import 'api_exception.dart';

class ChintamaniApiInterceptor extends Interceptor {
  ChintamaniApiInterceptor({
    required this.dio,
    required this.getAccessToken,
    required this.getRefreshToken,
    required this.onTokensUpdated,
    required this.onSessionExpired,
  });

  final Dio dio;
  final Future<String?> Function() getAccessToken;
  final Future<String?> Function() getRefreshToken;
  final Future<void> Function(String newAccessToken, String newRefreshToken)
  onTokensUpdated;
  final Future<void> Function() onSessionExpired;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Attach common headers
    options.headers['Accept'] = 'application/json';
    if (options.data is! FormData) {
      options.headers['Content-Type'] = 'application/json';
    }

    if (ApiEndpoints.isPublicAuthEndpoint(options.path)) {
      options.headers.remove('Authorization');
      options.headers.remove('authorization');
    } else {
      final token = await getAccessToken();
      if (token == null || token.isEmpty) {
        return handler.reject(
          DioException(
            requestOptions: options,
            error: ApiException('Authentication token is missing.'),
          ),
        );
      }
      options.headers['Authorization'] = 'Bearer $token';
    }

    if (kDebugMode) {
      debugPrint(
        '========== API REQUEST ==========\n'
        'Method: ${options.method}\n'
        'URL: ${options.uri}\n'
        'Headers: ${_formatData(options.headers)}\n'
        'Query: ${_formatData(options.queryParameters)}\n'
        'Body: ${_formatData(options.data)}\n'
        '===============================',
      );
    }
    return handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      debugPrint(
        '========== API RESPONSE ==========\n'
        'Method: ${response.requestOptions.method}\n'
        'URL: ${response.requestOptions.uri}\n'
        'Status: ${response.statusCode}\n'
        'Headers: ${_formatData(response.headers.map)}\n'
        'Body: ${_formatData(response.data)}\n'
        '=================================',
      );
    }
    return handler.next(response);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      debugPrint(
        '========== API ERROR ==========\n'
        'Method: ${err.requestOptions.method}\n'
        'URL: ${err.requestOptions.uri}\n'
        'Status: ${err.response?.statusCode}\n'
        'Type: ${err.type}\n'
        'Message: ${err.message}\n'
        'Response: ${_formatData(err.response?.data)}\n'
        '==============================',
      );
    }

    // Handle 401 Unauthorized -> Attempt automatic token refresh
    if (err.response?.statusCode == 401 &&
        !ApiEndpoints.isPublicAuthEndpoint(err.requestOptions.path) &&
        !err.requestOptions.path.contains(ApiEndpoints.refreshToken)) {
      final refreshed = await _attemptTokenRefresh();
      if (refreshed) {
        final newToken = await getAccessToken();
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';

        // Retry the original failed request
        final retryResponse = await dio.fetch(err.requestOptions);
        return handler.resolve(retryResponse);
      } else {
        await onSessionExpired();
      }
    }

    return handler.reject(
      DioException(
        requestOptions: err.requestOptions,
        response: err.response,
        type: err.type,
        error: ApiException.fromDioError(err),
      ),
    );
  }

  String _formatData(Object? data) {
    if (data is FormData) {
      return jsonEncode({
        'fields': _sanitize(Map.fromEntries(data.fields)),
        'files': data.files
            .map(
              (entry) => {
                'field': entry.key,
                'filename': entry.value.filename,
                'length': entry.value.length,
              },
            )
            .toList(),
      });
    }
    return jsonEncode(_sanitize(data));
  }

  Object? _sanitize(Object? value, [String? key]) {
    if (key != null && _isSensitiveKey(key)) return '<redacted>';
    if (value is Map) {
      return value.map(
        (key, value) =>
            MapEntry(key.toString(), _sanitize(value, key.toString())),
      );
    }
    if (value is Uint8List) {
      return '<${value.length} bytes>';
    }
    if (value is Iterable && value is! String) {
      return value.map((item) => _sanitize(item)).toList();
    }
    if (value is MultipartFile) {
      return {'filename': value.filename, 'length': value.length};
    }
    return value;
  }

  bool _isSensitiveKey(String key) {
    final normalized = key.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return normalized.contains('authorization') ||
        normalized.contains('token') ||
        normalized.contains('password') ||
        normalized.contains('otp') ||
        normalized.contains('secret') ||
        normalized.contains('phone') ||
        normalized.contains('email') ||
        normalized.contains('pan') ||
        normalized.contains('aadhaar') ||
        normalized.contains('adhar');
  }

  Future<bool> _attemptTokenRefresh() async {
    try {
      final refreshToken = await getRefreshToken();
      if (refreshToken == null || refreshToken.isEmpty) return false;

      // Use a clean Dio instance to avoid interceptor loops
      final tokenDio = Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl));
      final response = await tokenDio.post(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': refreshToken},
      );

      if (response.statusCode == 200 && response.data != null) {
        final newAccess = response.data['access_token'] as String?;
        final newRefresh = response.data['refresh_token'] as String?;
        if (newAccess != null && newRefresh != null) {
          await onTokensUpdated(newAccess, newRefresh);
          return true;
        }
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}
