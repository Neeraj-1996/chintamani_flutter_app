import 'dart:convert';
import 'dart:typed_data';

import 'package:chintamani/core/network/api_client.dart';
import 'package:chintamani/core/routes/app_routes.dart';
import 'package:chintamani/screens/loan_calculate/loan_calculator_screen.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('hides tenure selection and submits a fixed 12-month tenure', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'accessToken': 'test-token'});

    final apiClient = ApiClient.instance;
    final originalAdapter = apiClient.dio.httpClientAdapter;
    final adapter = _CompanyDetailsAdapter();
    apiClient.dio.httpClientAdapter = adapter;
    apiClient.setTokens(accessToken: 'test-token', refreshToken: '');

    addTearDown(() {
      apiClient.dio.httpClientAdapter = originalAdapter;
      apiClient.setTokens(accessToken: '', refreshToken: '');
      SharedPreferences.setMockInitialValues({});
    });

    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: AppRoutes.onGenerateRoute,
        home: const LoanCalculatorScreen(
          companyData: {
            'companyName': 'Example Company',
            'companyAddress': 'Example Street',
            'workingYears': '5',
            'empType': 'Salaried',
            'salary': '50000',
            'salaryMode': 'Monthly',
            'workingEmail': 'user@example.test',
            'companyState': 'State',
            'companyCity': 'City',
            'companyPinCode': '123456',
          },
        ),
      ),
    );

    expect(find.text('Choose Repayment Tenure'), findsNothing);
    expect(find.text('Repayment Tenure'), findsNothing);
    expect(find.text('Select tenure'), findsNothing);

    final submitButton = find.text('Submit Application');
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(adapter.requestData?['tenure'], 12);
  });
}

class _CompanyDetailsAdapter implements HttpClientAdapter {
  Map<String, dynamic>? requestData;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final data = options.data;
    requestData = data is String
        ? Map<String, dynamic>.from(jsonDecode(data) as Map)
        : Map<String, dynamic>.from(data as Map);

    return ResponseBody.fromString(
      jsonEncode({'status': true, 'order_id': 'CFL-TEST-123'}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
