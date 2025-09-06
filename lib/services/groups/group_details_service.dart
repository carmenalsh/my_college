import 'dart:io';

import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/groups/details/group_details_model.dart';
import 'package:my_college/model/final%20interview/interview_info_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GroupDetailsService {

  //String server = "http://192.168.137.224/api/doctor";
    String server = "http://192.168.242.187/api/doctor";
   // String server = "http://192.168.1.107/api/doctor";
  Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 10),
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
  );
  final token = getIt<SharedPreferences>().getString("token");
  //  -- Final Interview Details --
  Future<InterviewInfoModel> getFinalInterviewDetails(String token, int groupId) async {
  try {
    final response = await dio.get(
      '$server/groupDetails/finalInterview/$groupId',
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
        },
      ),
    );

    if (response.statusCode == 200) {
      return InterviewInfoModel.fromJson(response.data);
    } else {
      throw Exception("فشل بجلب تفاصيل الغروب: ${response.statusCode}");
    }
  } on DioException catch (e) {
    print("Dio error: ${e.response?.data}");
    throw Exception("فشل بجلب تفاصيل الغروب");
  }
}
//  -- Form Requestes Details --
Future<GroupDetailsModel> getFormRequestesDetails(String token, int groupId) async {
  try {
    final response = await dio.get(
      '$server/groupDetails/formRequest/$groupId',
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
        },
      ),
    );

    if (response.statusCode == 200) {
      return GroupDetailsModel.fromMap(response.data);
    } else {
      throw Exception("فشل بجلب تفاصيل الغروب: ${response.statusCode}");
    }
  } on DioException catch (e) {
    print("Dio error: ${e.response?.data}");
    throw Exception("فشل بجلب تفاصيل الغروب");
  }
}
Future<File> downloadFormOne(String token, int formOneId) async {
    final url = "$server/formOne/download/$formOneId";

    try {
     
      Directory dir = await getApplicationDocumentsDirectory();
      String savePath = "${dir.path}/attachment_$formOneId.pdf"; 

      await dio.download(
        url,
        savePath,
        options: Options(
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer $token",
          },
          responseType: ResponseType.bytes, 
        ),
      );

      return File(savePath);
    } catch (e) {
      throw Exception("فشل تحميل الملف: $e");
    }
  }


}