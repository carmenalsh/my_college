import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/form/form_operation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FormOperationsService {
  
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
 
  Future<FormOperationModel> approvedForm(String token, int groupId) async {
    try {
      final response = await dio.get(
        "$server/formOne/approved/$groupId",
        options: Options(
          headers: {
            "Authorization": "Bearer $token", 
          },
        ),
        data: {}, 
      );

      if (response.statusCode == 200) {
        return FormOperationModel.fromJson(response.data);
      } else {
        throw Exception("فشل الطلب: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception("Dio Error: ${e.response?.data ?? e.message}");
    }
  }

  Future<FormOperationModel> rejectForm(String token, int groupId) async {
    try {
      final response = await dio.get(
        "$server/formOne/reject/$groupId",
        options: Options(
          headers: {
            "Authorization": "Bearer $token", 
          },
        ),
        data: {}, 
      );

      if (response.statusCode == 200) {
        return FormOperationModel.fromJson(response.data);
      } else {
        throw Exception("فشل الطلب: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception("Dio Error: ${e.response?.data ?? e.message}");
    }
  }
}