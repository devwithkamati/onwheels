import 'package:http/http.dart' as http;

import '../model/add_customer_model.dart';
import 'api_url.dart';

class CustomerService {
  Future<bool> addCustomer(AddCustomerRequest request) async {
    try {
      final response = await http.post(
        Uri.parse(ApiUrls.addCustomer),
        body: request.toMap(),
      );

      print(response.body);

      return response.statusCode == 200;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
