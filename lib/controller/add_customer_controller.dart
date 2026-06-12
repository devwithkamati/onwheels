import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:onnwheels/view/dashbord_screen.dart';

import '../model/add_customer_model.dart';
import '../service/add_customer_service.dart';
import '../utils/local_storage.dart';

class CustomerController extends GetxController {
  RxString status = "Active".obs;
  RxString customerType = "Individual".obs;
  RxString selectedState = "Uttar Pradesh".obs;

  TextEditingController customerNameController = TextEditingController();

  TextEditingController mobileController = TextEditingController();

  TextEditingController alternateController = TextEditingController();

  TextEditingController addressController = TextEditingController();

  TextEditingController cityController = TextEditingController();

  TextEditingController stateController = TextEditingController();

  TextEditingController emailController = TextEditingController();

  TextEditingController whatsappController = TextEditingController();

  TextEditingController vehicleController = TextEditingController();

  TextEditingController brandController = TextEditingController();

  final CustomerService _service = CustomerService();

  RxBool isLoading = false.obs;

  Future<void> addCustomer() async {
    try {
      isLoading.value = true;

      final request = AddCustomerRequest(
        customerName: customerNameController.text.trim(),
        mobileNumber: mobileController.text.trim(),
        alternateNumber: alternateController.text.trim(),
        address: addressController.text.trim(),
        city: cityController.text.trim(),
        state: selectedState.value,
        customerType: customerType.value,
        emailID: emailController.text.trim(),
        whatsAppNo: whatsappController.text.trim(),
        vehicleNo: vehicleController.text.trim(),
        brand: brandController.text.trim(),
        outstanding: "0",
        status: status.value,
        lastVisit: DateTime.now().toIso8601String(),
        uniqueId: LocalStorage.getUniqueId(),
      );

      bool success = await _service.addCustomer(request);

      if (success) {
        Get.snackbar(
          "Success",
          "Customer Added Successfully",
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
        );

        Future.delayed(const Duration(seconds: 1), () {
          Get.offAll(() => const DashBoardScreen());
        });
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
