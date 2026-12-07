import 'package:dio/dio.dart';

import '../core/constants/api_endpoints.dart';
import '../core/network/api_client.dart';
import '../core/network/api_exception.dart';
import '../screens/user_profile/profile_data.dart';

class UserProfileRepository {
  UserProfileRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  final Dio _dio;

  Future<ProfileData> fetchUserProfile() async {
    try {
      final response = await _dio.post(ApiEndpoints.getUserProfile);
      final raw = response.data;
      if (raw is! Map) {
        throw ApiException('Unexpected profile response.');
      }

      final body = Map<String, dynamic>.from(raw);
      final status = body['status'];
      if (status != true && status != 200 && status != '200') {
        throw ApiException(body['msg'] ?? 'Unable to load profile.');
      }

      final profiles = body['response'];
      if (profiles is! List || profiles.isEmpty || profiles.first is! Map) {
        throw ApiException('Profile details were missing from the response.');
      }

      return ProfileData.fromJson(
        Map<String, dynamic>.from(profiles.first as Map),
      );
    } on DioException catch (error) {
      throw error.error is ApiException
          ? error.error as ApiException
          : ApiException.fromDioError(error);
    }
  }
}
