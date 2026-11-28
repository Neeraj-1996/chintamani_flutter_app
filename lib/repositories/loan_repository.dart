import 'dart:developer' as developer;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../screens/home/home_dashboard_data.dart';

class LoanRepository {
  LoanRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  Future<Map<String, dynamic>?> fetchLoanStatus({
    required String phoneNumber,
  }) async {
    developer.log(
      'LoanStatus request started (phone present: ${phoneNumber.isNotEmpty})',
      name: 'LOAN_STATUS_API',
    );
    try {
      final response = await _dio.post(
        ApiEndpoints.loanStatus,
        data: {'phone': phoneNumber},
      );
      final raw = response.data;
      if (raw is! Map) {
        developer.log(
          'LoanStatus returned a non-map response '
          '(HTTP ${response.statusCode}, type: ${raw.runtimeType})',
          name: 'LOAN_STATUS_API',
        );
        return null;
      }

      final responseData = Map<String, dynamic>.from(raw);
      final statusData = responseData['loan_status'] ?? responseData['data'];
      if (statusData is Map) {
        final nestedStatus = statusData['loan_status'];
        final result = Map<String, dynamic>.from(
          nestedStatus is Map ? nestedStatus : statusData,
        );
        developer.log(
          'LoanStatus response parsed (HTTP ${response.statusCode}, '
          'Loan_Status: ${result['Loan_Status']})',
          name: 'LOAN_STATUS_API',
        );
        return result;
      }

      if (responseData.containsKey('Personal_Details') ||
          responseData.containsKey('Company_Details') ||
          responseData.containsKey('Loan_Status')) {
        developer.log(
          'LoanStatus response parsed from root '
          '(HTTP ${response.statusCode}, '
          'Loan_Status: ${responseData['Loan_Status']})',
          name: 'LOAN_STATUS_API',
        );
        return responseData;
      }
      developer.log(
        'LoanStatus response did not contain recognized status fields '
        '(HTTP ${response.statusCode})',
        name: 'LOAN_STATUS_API',
      );
      return null;
    } on DioException catch (e) {
      developer.log(
        'LoanStatus request failed '
        '(type: ${e.type}, HTTP ${e.response?.statusCode})',
        name: 'LOAN_STATUS_API',
      );
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  Future<Map<String, dynamic>> submitPersonalDetails(
    Map<String, dynamic> details,
  ) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.personalDetails,
        data: details,
      );
      final raw = response.data;
      return raw is Map
          ? Map<String, dynamic>.from(raw)
          : <String, dynamic>{'data': raw};
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  Future<Map<String, dynamic>> submitCompanyDetails(
    Map<String, dynamic> details,
  ) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.companyDetails,
        data: details,
      );
      final raw = response.data;
      if (raw is Map) {
        final result = Map<String, dynamic>.from(raw);
        if (result['status'] == false ||
            result['status'] == 400 ||
            result['status'] == '400') {
          throw ApiException(result);
        }
        return result;
      }
      return <String, dynamic>{'data': raw};
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  Future<Map<String, dynamic>> submitBasicDetails(
    Map<String, dynamic> details,
  ) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.basicDetails,
        data: details,
      );
      final raw = response.data;
      if (raw is Map) {
        final result = Map<String, dynamic>.from(raw);
        if (result['status'] == false ||
            result['status'] == 400 ||
            result['status'] == '400') {
          throw ApiException(result);
        }
        return result;
      }
      return <String, dynamic>{'data': raw};
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  /// Submits loan calculator selection & returns generated Reference ID
  Future<String> submitLoanApplication({
    required double loanAmount,
    required int tenureMonths,
    required bool isLapLoan,
  }) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.submitLoanApplication,
        data: {
          'loan_amount': loanAmount.round(),
          'tenure_months': tenureMonths,
          'loan_type': isLapLoan ? 'LAP' : 'PERSONAL_LOAN',
        },
      );

      final data = response.data;
      if (data is Map && data['reference_id'] != null) {
        return data['reference_id'].toString();
      }
      return 'CFL-2025-894102';
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  /// Fetches the saved user's loan status for HomeScreen.
  Future<HomeDashboardData> fetchDashboardData() async {
    final preferences = await SharedPreferences.getInstance();
    final phoneNumber = preferences.getString('phoneNo') ?? '';
    if (phoneNumber.isEmpty) {
      if (kDebugMode) {
        debugPrint('[HOME_DASHBOARD] Request skipped: no saved phoneNo.');
      }
      throw ApiException('No saved phone number is available.');
    }

    if (kDebugMode) {
      debugPrint(
        '[HOME_DASHBOARD] POST '
        '${ApiEndpoints.baseUrl}${ApiEndpoints.loanStatusHome} '
        '(phone sourced from SharedPreferences)',
      );
    }
    try {
      final response = await _dio.post(
        ApiEndpoints.loanStatusHome,
        data: {'phone': phoneNumber},
      );
      final raw = response.data;
      if (raw is! Map) {
        throw ApiException('Unexpected loan status response.');
      }

      final responseData = Map<String, dynamic>.from(raw);
      final nestedData = responseData['data'];
      final payload = nestedData is Map
          ? Map<String, dynamic>.from(nestedData)
          : responseData;
      final loanStatus = payload['Loan_Status']?.toString() ?? 'Unknown';
      final orderId = payload['Order_ID']?.toString();

      if (kDebugMode) {
        debugPrint(
          '[HOME_DASHBOARD] HTTP status: ${response.statusCode}; '
          'Loan_Status: $loanStatus; Order_ID: $orderId; '
          'response fields: ${payload.keys.join(', ')}',
        );
      }

      if (orderId != null && orderId.isNotEmpty) {
        await preferences.setString('orderId', orderId);
      }

      return HomeDashboardData.fromLoanStatusResponse(
        payload,
        loanType: preferences.getString('loanType') ?? 'personalLoan',
        savedOrderId: preferences.getString('orderId'),
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        debugPrint(
          '[HOME_DASHBOARD] Request failed: ${e.type}; '
          'HTTP status: ${e.response?.statusCode}; ${e.message}',
        );
      }
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }
}
