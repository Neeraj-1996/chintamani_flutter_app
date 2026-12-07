import 'dart:convert';
import 'dart:typed_data';

import 'package:chintamani/core/routes/app_routes.dart';
import 'package:chintamani/core/network/api_client.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('profile route opens ProfileScreen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'accessToken': 'profile-token'});
    final dio = ApiClient.instance.dio;
    final originalAdapter = dio.httpClientAdapter;
    dio.httpClientAdapter = _ProfileRouteAdapter();
    addTearDown(() {
      dio.httpClientAdapter = originalAdapter;
      SharedPreferences.setMockInitialValues({});
    });

    await tester.pumpWidget(
      MaterialApp(
        initialRoute: AppRoutes.profile,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('CHINTAMANI FINLEASE'), findsOneWidget);
    expect(find.text('Profile Route'), findsNWidgets(2));
  });
}

class _ProfileRouteAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      jsonEncode({
        'status': true,
        'msg': 'success',
        'response': [
          {
            'first_name': 'Profile',
            'last_name': 'Route',
            'phone_no': '1234567890',
            'official_mail': 'profile@example.test',
          },
        ],
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
