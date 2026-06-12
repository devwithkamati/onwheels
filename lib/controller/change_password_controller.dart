import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/change_password_model.dart';
import '../service/change_password_service.dart';
import '../utils/local_storage.dart';
import '../view/profile_page/profile_screen.dart';

class ChangePasswordController extends GetxController {
  final ChangePasswordService _service = ChangePasswordService();

  final oldPasswordController = TextEditingController();

  final newPasswordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  RxBool isLoading = false.obs;

  Future<void> changePassword() async {
    try {
      isLoading.value = true;

      final uniqueId = LocalStorage.box.read(LocalStorage.uniqueId) ?? "";

      final model = ChangePasswordModel(
        oldPassword: oldPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
        confirmPassword: confirmPasswordController.text.trim(),
      );

      final response = await _service.changePassword(model, uniqueId);

      if (response["Status"] == true) {
        Get.snackbar(
          "Success",
          response["Message"] ?? "Password Changed Successfully",
        );

        oldPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();

        Future.delayed(const Duration(seconds: 1), () {
          Get.offAll(() => ProfileScreen());
        });
      } else {
        Get.snackbar("Error", response["Message"]);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
