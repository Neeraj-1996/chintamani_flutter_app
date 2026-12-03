import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
          if (_inMemoryAccessToken?.isNotEmpty == true) {
            return _inMemoryAccessToken;
          }
          final preferences = await SharedPreferences.getInstance();
          return preferences.getString('accessToken');
        },
        getRefreshToken: () async {
          if (_inMemoryRefreshToken?.isNotEmpty == true) {
            return _inMemoryRefreshToken;
          }
          final preferences = await SharedPreferences.getInstance();
          return preferences.getString('refreshToken');
        },
        onTokensUpdated: (newAccess, newRefresh) async {
          _inMemoryAccessToken = newAccess;
          _inMemoryRefreshToken = newRefresh;
          final preferences = await SharedPreferences.getInstance();
          await preferences.setString('accessToken', newAccess);
          await preferences.setString('refreshToken', newRefresh);
        },
        onSessionExpired: () async {
          _inMemoryAccessToken = null;
          _inMemoryRefreshToken = null;
          final preferences = await SharedPreferences.getInstance();
          await preferences.remove('accessToken');
          await preferences.remove('refreshToken');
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
