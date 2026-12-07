import 'dart:typed_data';

import 'package:chintamani/core/network/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('401 response invokes the session-expired handler', () async {
    SharedPreferences.setMockInitialValues({
      'accessToken': 'expired-access-token',
      'refreshToken': '',
    });

    final apiClient = ApiClient.instance;
    final originalAdapter = apiClient.dio.httpClientAdapter;
    apiClient.dio.httpClientAdapter = _UnauthorizedAdapter();
    apiClient.setTokens(accessToken: 'expired-access-token', refreshToken: '');
    var sessionExpiredCount = 0;
    apiClient.setSessionExpiredHandler(() async {
      sessionExpiredCount++;
    });

    addTearDown(() {
      apiClient.dio.httpClientAdapter = originalAdapter;
      apiClient.setSessionExpiredHandler(null);
      apiClient.setTokens(accessToken: '', refreshToken: '');
      SharedPreferences.setMockInitialValues({});
    });

    await expectLater(
      apiClient.dio.get('protected-resource'),
      throwsA(isA<DioException>()),
    );

    expect(sessionExpiredCount, 1);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getString('accessToken'), isNull);
    expect(preferences.getString('refreshToken'), isNull);
  });
}

class _UnauthorizedAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      '{"message":"Unauthenticated."}',
      401,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
