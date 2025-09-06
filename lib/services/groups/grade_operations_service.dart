import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/main.dart';
import 'package:my_college/model/final%20interview/insert_garde_model.dart';
import 'package:my_college/model/final%20interview/update_grade_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GradeOperationsService {

  //String server = "http://192.168.137.224/api/doctor";
  String server = "http://192.168.242.187/api/doctor";
  //String server = "http://192.168.1.107/api/doctor";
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

  insertGrade(String token, InsertGardeModel model,) async{
     Response response = await dio.post(
      "$server/groupDetails/insertGrade",
      data: model.toJson(),
      options: Options(
    headers: {"Authorization": "Bearer $token"},
  ),
    );
     if (response.statusCode == 200) {
     await prefs.setString("title", response.data["title"]);
      await prefs.setString('body', response.data['body']);
      return null;
    } else if (response.statusCode == 422) {
      print("حدث خطأ : ${response.data}");
      return response.data;
    }

    throw Exception('Login failed with status: ${response.statusCode}');
  }
   updateGrade({required UpdateGradeModel model}) async{
     Response response = await dio.post(
      // تاكدي من ال api !!!!!!!!!!!!!!!!!!!!!!0

      "$server/groupDetails/updateGrade",
      data: model.toMap(),
      options: Options(
    headers: {"Authorization": "Bearer $token"},
  ),
    );
     if (response.statusCode == 200) {
     await prefs.setString("title", response.data["title"]);
      await prefs.setString('body', response.data['body']);
      return null;
    } else if (response.statusCode == 422) {
      print("حدث خطأ : ${response.data}");
      return response.data;
    }

    throw Exception('Update failed with status: ${response.statusCode}');
  }
}