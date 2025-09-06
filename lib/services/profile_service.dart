import 'dart:io';

import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/form/form_operation_model.dart';
import 'package:my_college/model/profile/get_profile_info/profile_response_model.dart';
import 'package:my_college/model/profile/update_profile/update_profile_info_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {

//  String server = "http://192.168.137.224/api/doctor";
   String server = "http://192.168.242.187/api/doctor";
  //String server = "http://192.168.1.107/api/doctor";
  Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30), 
    receiveTimeout: const Duration(seconds: 60),
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
  );
  final token = getIt<SharedPreferences>().getString("token");
  Future<ProfileResponseModel> getProfileInfo(String token) async{
     try {
      final response = await dio.get(
        '$server/profile/showProfile',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        dynamic data = response.data;
        print("عدد الغروبات: ${data.length}");
        print("Response status: ${response.statusCode}");
        print("Response data: ${response.data}");
        return ProfileResponseModel.fromMap(response.data);
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }
  // Update info
  Future<FormOperationModel> updateProfile(UpdateProfileRequest request, String token) async {
    final response = await dio.post("$server/profile/updateProfile", data: request.toJson(), options: Options(
    headers: {
      "Authorization": "Bearer $token",
      "Content-Type": "application/json",
    },
  ),);
    return FormOperationModel.fromJson(response.data);
  }
// Update Image
Future<FormOperationModel> updateProfilePicture(String filePath, String token) async {
  final formData = FormData.fromMap({
    "profile_image": await MultipartFile.fromFile(
      filePath,
      filename: filePath.split('/').last, // اسم الملف من المسار
    ),
  });

  final response = await dio.post(
    "$server/profile/updateProfilePicture",
    data: formData,
    options: Options(headers: {"Authorization": "Bearer $token"}),
  );

  return FormOperationModel.fromJson(response.data);
}

// Future<FormOperationModel> updateProfilePicture(String filePath, String token) async {
//   final file = File(filePath);

//   final formData = FormData.fromMap({
//     "profile_image": await MultipartFile.fromFile(
//       file.path,
//       filename: file.path.split('/').last,
//     ),
//   });

//   final response = await dio.post(
//     "$server/profile/updateProfilePicture",
//     data: formData,
//     options: Options(
//       headers: {
//         "Authorization": "Bearer $token",
//       },
//     ),
//   );

//   return FormOperationModel.fromJson(response.data);
// }

// Future<FormOperationModel> updateProfilePicture(String fileName, String token) async {
//   // إنشاء ملف وهمي مؤقت يحتوي الاسم فقط
//   final tempFile = await File('${Directory.systemTemp.path}/$fileName').writeAsString('dummy content');

//   final formData = FormData.fromMap({
//     "profile_image": await MultipartFile.fromFile(
//       tempFile.path,
//       filename: fileName,
//     ),
//   });

//   final response = await dio.post(
//     "$server/profile/updateProfilePicture",
//     data: formData,
//     options: Options(
//       headers: {
//         "Authorization": "Bearer $token",
//       },
//     ),
//   );

//   return FormOperationModel.fromJson(response.data);
// }

// Future<FormOperationModel> updateProfilePicture(String imagePath, String token) async {
//   final fileName = imagePath.split('/').last;

//   final formData = FormData.fromMap({
//     "profile_image": await MultipartFile.fromFile(
//       imagePath,
//       filename: fileName,
//     ),
//   });

//   final response = await dio.post(
//     "$server/profile/updateProfilePicture",
//     data: formData,
//     options: Options(
//       headers: {
//         "Authorization": "Bearer $token",
//       },
//     ),
//   );

//   return FormOperationModel.fromJson(response.data);
// }

// Future<FormOperationModel> updateProfilePicture(String fileName, String token) async {
//   final formData = FormData.fromMap({
//     "profile_image": fileName, // فقط الاسم
//   });

//   final response = await dio.post(
//     "$server/profile/updateProfilePicture",
//     data: formData,
//     options: Options(
//       headers: {
//         "Authorization": "Bearer $token",
//       },
//     ),
//   );

//   return FormOperationModel.fromJson(response.data);
// }

// Future<FormOperationModel> updateProfilePicture(String imagePath, String token) async {
//   final fileName = imagePath.split('/').last;

//   final formData = FormData.fromMap({
//     "profile_picture": await MultipartFile.fromFile(
//       imagePath,
//       filename: fileName, 
//     ),
//   });

//   final response = await dio.post(
//     "$server/profile/updateProfilePicture",
//     data: formData,
//     options: Options(
//       headers: {
//         "Authorization": "Bearer $token",
//       },
//     ),
//   );

//   return FormOperationModel.fromJson(response.data);
// }

  // Future<FormOperationModel> updateProfilePicture(String imagePath, String token) async {
  //   final formData = FormData.fromMap({
  //     "$server/profile/updateProfilePicture": await MultipartFile.fromFile(imagePath),
  //   });

  //   final response = await dio.post("$server/profile/updateProfilePicture", data: formData);
  //   return FormOperationModel.fromJson(response.data);
  // }
}