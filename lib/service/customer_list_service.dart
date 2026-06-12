import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/customer_list_model.dart';
import 'api_url.dart';

class CustomerListService {
  Future<CustomerListModel> getCustomers() async {
    final response = await http.get(Uri.parse(ApiUrls.customerList));

    if (response.statusCode == 200) {
      return CustomerListModel.fromJson(jsonDecode(response.body));
    }

    throw Exception("Failed to load customers");
  }
}
