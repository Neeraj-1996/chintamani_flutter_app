import 'package:dio/dio.dart';

import '../constants/api_endpoints.dart';
import 'api_interceptor.dart';

class ApiClient {
  ApiClient._internal() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiEndpoints.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
      ),
    );

    dio.interceptors.add(
      ChintamaniApiInterceptor(
        dio: dio,
        getAccessToken: () async {
          // TODO: Replace with FlutterSecureStorage / SharedPreferences read
          return _inMemoryAccessToken;
        },
        getRefreshToken: () async {
          // TODO: Replace with FlutterSecureStorage / SharedPreferences read
          return _inMemoryRefreshToken;
        },
        onTokensUpdated: (newAccess, newRefresh) async {
          _inMemoryAccessToken = newAccess;
          _inMemoryRefreshToken = newRefresh;
        },
        onSessionExpired: () async {
          _inMemoryAccessToken = null;
          _inMemoryRefreshToken = null;
          // TODO: Navigate to Login screen if needed
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._internal();
  late final Dio dio;

  String? _inMemoryAccessToken;
  String? _inMemoryRefreshToken;

  void setTokens({required String accessToken, required String refreshToken}) {
    _inMemoryAccessToken = accessToken;
    _inMemoryRefreshToken = refreshToken;
  }
}
