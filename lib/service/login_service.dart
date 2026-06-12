import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/login_model.dart';
import 'api_url.dart';

class LoginService {
  Future<LoginModel?> login({
    required String mobile,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.login),

        body: {"Mobile": mobile, "Password": password},
      );

      if (response.statusCode == 200) {
        return LoginModel.fromJson(jsonDecode(response.body));
      }

      return null;
    } catch (e) {
      print("Login Error : $e");
      return null;
    }
  }
}
