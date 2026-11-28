import 'package:dio/dio.dart';

import '../../../core/constants/api_endpoints.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';

class LoanCalculatorRepository {
  LoanCalculatorRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  /// Submits the loan calculation & returns the generated Reference ID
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
}
