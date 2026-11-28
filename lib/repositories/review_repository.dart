import 'package:dio/dio.dart';

import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../screens/review_model/review_model.dart';

class ReviewRepository {
  ReviewRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  Future<List<ReviewReasonItem>> fetchReasons() async {
    try {
      final response = await _dio.get(ApiEndpoints.reviewReasons);
      final body = response.data;
      if (body is! Map) {
        throw ApiException('Unexpected response while loading reasons.');
      }

      _validateApiStatus(body, fallbackMessage: 'Unable to load reasons.');
      final rawReasons = body['data'];
      if (rawReasons is! List) {
        throw ApiException('Reasons were missing from the response.');
      }

      final reasons = rawReasons.map((item) {
        if (item is! Map) {
          throw ApiException('A reason had an invalid response format.');
        }

        final reason = ReviewReasonItem.fromJson(
          Map<String, dynamic>.from(item),
        );
        if (reason.id.isEmpty || reason.label.isEmpty) {
          throw ApiException('A reason was missing its ID or name.');
        }
        return reason;
      }).toList();

      if (reasons.isEmpty) {
        throw ApiException('No review reasons are available right now.');
      }
      return reasons;
    } on DioException catch (error) {
      throw error.error is ApiException
          ? error.error as ApiException
          : ApiException.fromDioError(error);
    }
  }

  Future<void> submitReason(SubmitReviewPayload payload) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.submitReviewReason,
        data: payload.toJson(),
      );
      final body = response.data;
      if (body is Map) {
        _validateApiStatus(body, fallbackMessage: 'Unable to submit feedback.');
      }
    } on DioException catch (error) {
      throw error.error is ApiException
          ? error.error as ApiException
          : ApiException.fromDioError(error);
    }
  }

  void _validateApiStatus(
    Map<dynamic, dynamic> body, {
    required String fallbackMessage,
  }) {
    final status = body['status'];
    if (status != null && status != 200 && status != '200' && status != true) {
      throw ApiException(body['message'] ?? fallbackMessage);
    }
  }
}
