import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';

class DocumentRepository {
  DocumentRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  static const Duration _uploadTimeout = Duration(seconds: 90);

  final Dio _dio;

  Future<void> uploadKycDocuments({
    required Uint8List profileImage,
    required String profileImageName,
    required Uint8List panImage,
    required String panImageName,
    required Uint8List aadhaarFrontImage,
    required String aadhaarFrontImageName,
    required Uint8List aadhaarBackImage,
    required String aadhaarBackImageName,
  }) async {
    try {
      final jpegType = DioMediaType('image', 'jpeg');
      final formData = FormData.fromMap({
        'profile_pic': MultipartFile.fromBytes(
          profileImage,
          filename: profileImageName,
          contentType: jpegType,
        ),
        'pan_card_photo': MultipartFile.fromBytes(
          panImage,
          filename: panImageName,
          contentType: jpegType,
        ),
        'aadhaar_front': MultipartFile.fromBytes(
          aadhaarFrontImage,
          filename: aadhaarFrontImageName,
          contentType: jpegType,
        ),
        'aadhaar_back': MultipartFile.fromBytes(
          aadhaarBackImage,
          filename: aadhaarBackImageName,
          contentType: jpegType,
        ),
      });

      final response = await _dio.post(
        ApiEndpoints.kycDocuments,
        data: formData,
        options: Options(
          sendTimeout: _uploadTimeout,
          receiveTimeout: _uploadTimeout,
        ),
      );
      final statusCode = response.statusCode;
      if (statusCode == null || statusCode < 200 || statusCode >= 300) {
        throw ApiException(
          response.data ?? 'Unable to upload KYC documents.',
          statusCode,
        );
      }

      final raw = response.data;
      if (raw is Map) {
        final result = Map<String, dynamic>.from(raw);
        if (result['status'] == false ||
            result['status'] == 400 ||
            result['status'] == '400') {
          throw ApiException(result);
        }
      }
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }

  Future<void> uploadFinancialDocuments({
    required Uint8List salarySlip1,
    required String salarySlip1Name,
    required Uint8List salarySlip2,
    required String salarySlip2Name,
    required Uint8List salarySlip3,
    required String salarySlip3Name,
    required Uint8List bankStatement,
    required String bankStatementName,
    required String bankStatementPin,
    required String salarySlipPin,
  }) async {
    try {
      final pdfType = DioMediaType('application', 'pdf');
      final formData = FormData.fromMap({
        'salary_slip1': MultipartFile.fromBytes(
          salarySlip1,
          filename: salarySlip1Name.isEmpty
              ? 'salary_slip1.pdf'
              : salarySlip1Name,
          contentType: pdfType,
        ),
        'salary_slip2': MultipartFile.fromBytes(
          salarySlip2,
          filename: salarySlip2Name.isEmpty
              ? 'salary_slip2.pdf'
              : salarySlip2Name,
          contentType: pdfType,
        ),
        'salary_slip3': MultipartFile.fromBytes(
          salarySlip3,
          filename: salarySlip3Name.isEmpty
              ? 'salary_slip3.pdf'
              : salarySlip3Name,
          contentType: pdfType,
        ),
        'bank_statement': MultipartFile.fromBytes(
          bankStatement,
          filename: bankStatementName.isEmpty
              ? 'bank_statement.pdf'
              : bankStatementName,
          contentType: pdfType,
        ),
        'bank_statement_pin1': bankStatementPin,
        'salary_slip_pin': salarySlipPin,
      });

      final response = await _dio.post(
        ApiEndpoints.loanDocuments,
        data: formData,
        options: Options(
          sendTimeout: _uploadTimeout,
          receiveTimeout: _uploadTimeout,
        ),
      );
      final statusCode = response.statusCode;
      if (statusCode == null || statusCode < 200 || statusCode >= 300) {
        throw ApiException(
          response.data ?? 'Unable to upload financial documents.',
          statusCode,
        );
      }

      final raw = response.data;
      if (raw is Map) {
        final result = Map<String, dynamic>.from(raw);
        if (result['status'] == false ||
            result['status'] == 400 ||
            result['status'] == '400') {
          throw ApiException(result);
        }
      }
    } on DioException catch (e) {
      throw e.error is ApiException
          ? e.error as ApiException
          : ApiException.fromDioError(e);
    }
  }
}
