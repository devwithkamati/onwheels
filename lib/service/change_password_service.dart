import 'package:dio/dio.dart';

import '../model/change_password_model.dart';
import 'api_url.dart';

class ChangePasswordService {
  final Dio _dio = Dio();

  Future<Map<String, dynamic>> changePassword(
    ChangePasswordModel model,
    String uniqueId,
  ) async {
    try {
      final response = await _dio.post(
        ApiUrls.changePassword,
        data: model.toJson(uniqueId),
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception(
        e.response?.data["Message"] ?? e.message ?? "Something went wrong",
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
