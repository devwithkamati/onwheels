import 'package:get/get.dart';
import 'package:onnwheels/service/jobcard_list_service.dart';

import '../model/jobcard_list_model.dart';
import '../service/api_url.dart';

class JobCardController extends GetxController {
  final JobcardListService apiService = JobcardListService();

  RxBool isLoading = false.obs;

  RxList<JobCardModel> jobCards = <JobCardModel>[].obs;
  RxString searchText = ''.obs;

  List<JobCardModel> get filteredJobCards {
    if (searchText.value.isEmpty) {
      return jobCards;
    }

    return jobCards.where((job) {
      return job.ownerName.toLowerCase().contains(
            searchText.value.toLowerCase(),
          ) ||
          job.carNumber.toLowerCase().contains(
            searchText.value.toLowerCase(),
          ) ||
          job.id.toString().contains(searchText.value);
    }).toList();
  }

  @override
  void onInit() {
    getJobCardList();
    super.onInit();
  }

  Future<void> getJobCardList() async {
    try {
      isLoading.value = true;

      final response = await apiService.getApi(ApiUrls.jobCardList);

      if (response.data["Status"] == true) {
        final List data = response.data["Data"];

        jobCards.assignAll(data.map((e) => JobCardModel.fromJson(e)));
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
