import 'package:dio/dio.dart';

class JobcardListService {
  final Dio dio = Dio();

  Future<Response> getApi(String url) async {
    return await dio.get(url);
  }

  Future<Response> postApi(String url, dynamic data) async {
    return await dio.post(url, data: data);
  }
}
