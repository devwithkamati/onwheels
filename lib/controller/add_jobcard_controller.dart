import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:onnwheels/view/dashbord_screen.dart';

import '../model/add_jobcard_model.dart';
import '../service/add_jobcard_service.dart';

class AddJobCardController extends GetxController {
  final AddJobCardService _service = AddJobCardService();

  RxBool isLoading = false.obs;

  Future<void> submitJobCard({
    required AddJobCardModel model,
    required List<XFile> images,
    XFile? video,
  }) async {
    try {
      isLoading.value = true;

      print("========== ADD JOB CARD REQUEST ==========");
      print("CustomerId : ${model.customerId}");
      print("OwnerName : ${model.ownerName}");
      print("CarNumber : ${model.carNumber}");
      print("Brand : ${model.brand}");
      print("Model : ${model.model}");
      print("FuelType : ${model.fuelType}");
      print("Color : ${model.color}");
      print("ManufacturingYear : ${model.manufacturingYear}");
      print("ChassisNumber : ${model.chassisNumber}");
      print("EngineNumber : ${model.engineNumber}");
      print("InsuranceCompany : ${model.insuranceCompany}");
      print("InsuranceExpiry : ${model.insuranceExpiry}");
      print("RC_Expiry : ${model.rcExpiry}");
      print("OdometerKM : ${model.odometerKM}");

      print("========== IMAGES ==========");

      for (int i = 0; i < images.length; i++) {
        print("Image ${i + 1} => ${images[i].path}");
      }

      print("========== VIDEO ==========");
      print(video?.path ?? "No Video Selected");

      final response = await _service.addJobCard(
        model: model,
        images: images,
        video: video,
      );

      print("========== API SUCCESS ==========");
      print("STATUS CODE => ${response.statusCode}");
      print("RESPONSE => ${response.data}");

      if (response.data["Status"] == true) {
        Get.snackbar(
          "Success",
          response.data["Message"] ?? "Job Card Added Successfully",
          snackPosition: SnackPosition.TOP,
        );

        await Future.delayed(const Duration(milliseconds: 1200));

        Get.offAll(() => const DashBoardScreen());

        return;
      }
    } on DioException catch (e) {
      print("========== DIO ERROR ==========");
      print("STATUS CODE => ${e.response?.statusCode}");
      print("MESSAGE => ${e.message}");
      print("RESPONSE DATA => ${e.response?.data}");
      print("REQUEST PATH => ${e.requestOptions.path}");

      if (e.response != null) {
        print("HEADERS => ${e.response?.headers}");
      }

      Get.snackbar(
        "Error",
        e.response?.data.toString() ?? e.message ?? "Something went wrong",
      );
    } catch (e, stackTrace) {
      print("========== GENERAL ERROR ==========");
      print(e.toString());
      print(stackTrace);

      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
