import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/profile_model.dart';
import 'api_url.dart';

class ProfileService {
  Future<ProfileModel?> getProfile({
    required String companyCode,
    required String uniqueId,
  }) async {
    try {
      final response = await http.get(
        Uri.parse(ApiUrls.getProfile(companyCode, uniqueId)),
      );

      if (response.statusCode == 200) {
        return ProfileModel.fromJson(jsonDecode(response.body));
      }

      return null;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
