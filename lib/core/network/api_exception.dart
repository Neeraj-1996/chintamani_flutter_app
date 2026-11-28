import 'package:dio/dio.dart';

class ApiException implements Exception {
  ApiException(dynamic error, [this.statusCode]) {
    message = _parseErrorMessage(error);
  }

  factory ApiException.fromDioError(DioException error) {
    final responseData = error.response?.data;
    if (responseData != null) {
      return ApiException(responseData, error.response?.statusCode);
    }

    final message = switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        'Request timed out. Please check your internet connection.',
      DioExceptionType.connectionError || DioExceptionType.unknown =>
        error.message ??
            'Network error. Please check your internet connection.',
      _ => error.message ?? 'Request failed. Please try again.',
    };

    return ApiException(message, error.response?.statusCode);
  }

  late final String message;
  final int? statusCode;

  String _parseErrorMessage(dynamic error) {
    if (error == null) {
      return 'Something went wrong. Please try again.';
    }

    if (error is String && error.trim().isNotEmpty) {
      return error;
    }

    if (error is Map<String, dynamic>) {
      // 1. Nested `errors` map or list (e.g., Laravel validation errors)
      final nestedErrors = error['errors'];
      if (nestedErrors is Map) {
        final buffer = StringBuffer();
        nestedErrors.forEach((_, value) {
          if (value is List) {
            for (final item in value) {
              buffer.writeln(item.toString());
            }
          } else if (value != null) {
            buffer.writeln(value.toString());
          }
        });
        final parsed = buffer.toString().trim();
        if (parsed.isNotEmpty) return parsed;
      } else if (nestedErrors is List && nestedErrors.isNotEmpty) {
        return nestedErrors.map((e) => e.toString()).join('\n');
      }

      // 2. `message` or `msg` field
      if (error['message'] is String &&
          (error['message'] as String).isNotEmpty) {
        return error['message'] as String;
      }
      if (error['msg'] is String && (error['msg'] as String).isNotEmpty) {
        return error['msg'] as String;
      }

      // 3. `error` field (Map or String)
      final innerError = error['error'];
      if (innerError is Map) {
        final buffer = StringBuffer();
        innerError.forEach((_, value) {
          if (value != null) buffer.writeln(value.toString());
        });
        final parsed = buffer.toString().trim();
        if (parsed.isNotEmpty) return parsed;
      } else if (innerError is String && innerError.isNotEmpty) {
        return innerError;
      }
    }

    return 'Request failed. Please try again.';
  }

  @override
  String toString() => message;
}
