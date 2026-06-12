import 'package:get/get.dart';

import '../model/profile_model.dart';
import '../service/profile_service.dart';
import '../utils/local_storage.dart';

class ProfileController extends GetxController {
  final ProfileService _service = ProfileService();

  RxBool isLoading = false.obs;

  Rxn<ProfileData> profileData = Rxn<ProfileData>();

  Future<void> getProfile() async {
    try {
      isLoading.value = true;

      String uniqueId = LocalStorage.getUniqueId();

      print("====================================");
      print("Stored UniqueId => $uniqueId");
      print("====================================");

      final response = await _service.getProfile(
        companyCode: "OW12345",
        uniqueId: uniqueId,
      );

      print("====================================");
      print("Profile API Status => ${response?.status}");
      print("Profile API Message => ${response?.message}");
      print("Profile UniqueId => ${response?.data?.uniqueId}");
      print("Profile Name => ${response?.data?.fullName}");
      print("Profile Role => ${response?.data?.role}");
      print("====================================");

      if (response != null &&
          response.status == true &&
          response.data != null) {
        profileData.value = response.data;

        print("Profile Assigned Successfully");
      } else {
        print("Profile Response Null");
      }
    } catch (e) {
      print("====================================");
      print("Profile Error => $e");
      print("====================================");

      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();

    print("ProfileController Init Called");

    getProfile();
  }
}
