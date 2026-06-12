import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/customer_list_model.dart';
import '../service/customer_list_service.dart';

class CustomerListController extends GetxController {
  final CustomerListService _service = CustomerListService();

  RxBool isLoading = false.obs;

  RxList<CustomerData> customerList = <CustomerData>[].obs;
  RxList<CustomerData> filteredCustomerList = <CustomerData>[].obs;

  TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    getCustomerList();
    super.onInit();
  }

  Future<void> getCustomerList() async {
    try {
      isLoading.value = true;

      final response = await _service.getCustomers();

      customerList.value = response.data ?? [];
      filteredCustomerList.value = response.data ?? [];
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void searchCustomer(String query) {
    if (query.isEmpty) {
      filteredCustomerList.value = customerList;
      return;
    }

    filteredCustomerList.value = customerList.where((customer) {
      final name = (customer.customerName ?? "").toLowerCase();

      final mobile = (customer.mobileNumber ?? "").toLowerCase();

      final search = query.toLowerCase();

      return name.contains(search) || mobile.contains(search);
    }).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
