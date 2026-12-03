import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:chintamani/core/network/api_client.dart';
import 'package:chintamani/providers/auth_provider.dart';

void main() {
  test('logout clears all local preferences', () async {
    SharedPreferences.setMockInitialValues({
      'accessToken': 'access-token',
      'refreshToken': 'refresh-token',
      'phoneNo': '9876543210',
      'loanType': 'personalLoan',
      'orderId': 'CFL-123',
    });

    final provider = AuthProvider();
    final preferences = await SharedPreferences.getInstance();
    ApiClient.instance.setTokens(
      accessToken: 'access-token',
      refreshToken: 'refresh-token',
    );

    await provider.logout();

    expect(preferences.getKeys(), isEmpty);
    expect(provider.isAuthenticated, isFalse);

    try {
      await ApiClient.instance.dio.get('protected-resource');
      fail('A protected request should not be sent without a token.');
    } on DioException catch (error) {
      expect(error.requestOptions.headers['Authorization'], isNull);
    }

    provider.dispose();
  });
}
