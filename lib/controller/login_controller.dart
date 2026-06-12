import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../service/login_service.dart';
import '../utils/local_storage.dart';
import '../view/dashbord_screen.dart';

class LoginController extends GetxController {
  final LoginService _service = LoginService();

  final TextEditingController mobileController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  RxBool isLoading = false.obs;

  Future<void> loginApi() async {
    if (mobileController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Enter Mobile Number",
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    if (passwordController.text.trim().isEmpty) {
      Get.snackbar("Error", "Enter Password", snackPosition: SnackPosition.TOP);
      return;
    }

    try {
      isLoading.value = true;

      final response = await _service.login(
        mobile: mobileController.text.trim(),
        password: passwordController.text.trim(),
      );

      isLoading.value = false;

      print("================================");
      print("Login Response Status => ${response?.status}");
      print("Login Message => ${response?.message}");
      print("UniqueId => ${response?.data?.uniqueId}");
      print("Name => ${response?.data?.fullName}");
      print("Role => ${response?.data?.role}");
      print("================================");

      if (response != null &&
          response.status == true &&
          response.data != null) {
        LocalStorage.saveLogin(
          uniqueIdValue: response.data?.uniqueId ?? "",
          fullName: response.data?.fullName ?? "",
          roleValue: response.data?.role ?? "",
        );

        print("Saved UniqueId => ${LocalStorage.getUniqueId()}");
        //
        // final profileController = Get.find<ProfileController>();
        //
        // await profileController.getProfile();

        Get.snackbar(
          "Success",
          response.message ?? "Login Successful",
          snackPosition: SnackPosition.TOP,
        );
        // await Get.find<ProfileController>().getProfile();

        Get.offAll(() => const DashBoardScreen());
      } else {
        Get.snackbar(
          "Error",
          response?.message ?? "Login Failed",
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      isLoading.value = false;

      print("Login Error => $e");

      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.TOP);
    }
  }

  @override
  void onClose() {
    mobileController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
