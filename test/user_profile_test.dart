import 'dart:convert';
import 'dart:typed_data';

import 'package:chintamani/core/constants/api_endpoints.dart';
import 'package:chintamani/core/network/api_client.dart';
import 'package:chintamani/repositories/user_profile_repository.dart';
import 'package:chintamani/screens/user_profile/profile_data.dart';
import 'package:chintamani/screens/user_profile/profile_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'posts to the authenticated profile endpoint and parses its response',
    () async {
      SharedPreferences.setMockInitialValues({'accessToken': 'profile-token'});
      final dio = ApiClient.instance.dio;
      final originalAdapter = dio.httpClientAdapter;
      final adapter = _ProfileResponseAdapter({
        'status': true,
        'msg': 'success',
        'response': [
          {
            'first_name': 'Alex',
            'last_name': 'Example',
            'phone_no': '1234567890',
            'd_o_b': null,
            'official_mail': 'alex@example.test',
            'address_state': 'State',
            'address_city': 'City',
            'local_address': '12 Example Road',
            'pin_code': '123456',
            'pan_card_no': 'ABCDE1234F',
            'aadhar_card_no': '123456789012',
            'profile_pic': null,
          },
        ],
      });
      dio.httpClientAdapter = adapter;
      addTearDown(() {
        dio.httpClientAdapter = originalAdapter;
        SharedPreferences.setMockInitialValues({});
      });

      final profile = await UserProfileRepository().fetchUserProfile();

      expect(adapter.requestOptions?.method, 'POST');
      expect(
        adapter.requestOptions?.uri.path,
        '/api/v1/${ApiEndpoints.getUserProfile}',
      );
      expect(
        adapter.requestOptions?.headers['Authorization'],
        'Bearer profile-token',
      );
      expect(profile.fullName, 'Alex Example');
      expect(profile.maskedPanNumber, 'ABCDE••••F');
      expect(profile.maskedAadhaarNumber, '•••• •••• 9012');
    },
  );

  testWidgets('profile screen displays values returned by the profile API', (
    tester,
  ) async {
    final profile = ProfileData.fromJson({
      'first_name': 'Alex',
      'last_name': 'Example',
      'phone_no': '1234567890',
      'd_o_b': null,
      'official_mail': 'alex@example.test',
      'address_state': 'State',
      'address_city': 'City',
      'local_address': '12 Example Road',
      'pin_code': '123456',
      'pan_card_no': 'ABCDE1234F',
      'aadhar_card_no': '123456789012',
      'profile_pic': null,
    });

    await tester.pumpWidget(
      MaterialApp(home: ProfileScreen(fetchProfile: () async => profile)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Alex Example'), findsNWidgets(2));
    expect(find.text('1234567890'), findsNWidgets(2));
    expect(find.text('alex@example.test'), findsNWidgets(2));
    expect(find.text('12 Example Road'), findsOneWidget);
    expect(find.text('City • State • PIN 123456'), findsOneWidget);
    expect(find.text('ABCDE••••F'), findsOneWidget);
    expect(find.text('•••• •••• 9012'), findsOneWidget);
    expect(find.text('Rahul Sharma'), findsNothing);
    expect(find.text('FULLY\nVERIFIED'), findsNothing);
  });

  testWidgets('profile screen shows the API error and keeps retry available', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ProfileScreen(
          fetchProfile: () async =>
              throw Exception('HTTP 405 Method Not Allowed'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Unable to load profile'), findsOneWidget);
    expect(find.text('Exception: HTTP 405 Method Not Allowed'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}

class _ProfileResponseAdapter implements HttpClientAdapter {
  _ProfileResponseAdapter(this.body);

  final Map<String, dynamic> body;
  RequestOptions? requestOptions;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requestOptions = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
