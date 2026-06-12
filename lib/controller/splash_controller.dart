import 'package:get/get.dart';

import '../utils/local_storage.dart';
import '../view/dashbord_screen.dart';
import '../view/login_screen.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    if (LocalStorage.isLoggedIn()) {
      Get.offAll(() => const DashBoardScreen());
    } else {
      Get.offAll(() => const LoginScreen());
    }
  }
}
