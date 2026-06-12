import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../model/add_jobcard_model.dart';

class AddJobCardService {
  final Dio _dio = Dio();

  Future<Response> addJobCard({
    required AddJobCardModel model,
    required List<XFile> images,
    XFile? video,
  }) async {
    FormData formData = FormData();

    // Text Fields
    model.toJson().forEach((key, value) {
      formData.fields.add(MapEntry(key, value.toString()));
    });

    // Images
    for (int i = 0; i < images.length; i++) {
      formData.files.add(
        MapEntry(
          "ImagePath${i + 1}",
          await MultipartFile.fromFile(
            images[i].path,
            filename: images[i].name,
          ),
        ),
      );
    }

    // Video
    if (video != null) {
      formData.files.add(
        MapEntry(
          "VideoPath",
          await MultipartFile.fromFile(video.path, filename: video.name),
        ),
      );
    }

    return await _dio.post(
      "https://oonwheels.in/api/JobCard/AddJobCard",
      data: formData,
      options: Options(contentType: "multipart/form-data"),
    );
  }
}
