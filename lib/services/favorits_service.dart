import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/favorits/favorits_model.dart';
import 'package:my_college/model/form/form_operation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritsService {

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
  // Files
  Future<FavoritsModel> getFavoritsFile(String token) async {
    try {
      final response = await dio.get(
        "$server/favorites/files",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        return FavoritsModel.fromJson(response.data);
      } else {
        throw Exception("فشل الطلب: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("خطأ أثناء جلب المفضلة: $e");
    }
  }
// Images
Future<FavoritsModel> getFavoritsImages(String token) async {
    try {
      final response = await dio.get(
        "$server/favorites/images",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
          },
        ),
      );

      if (response.statusCode == 200) {
        return FavoritsModel.fromJson(response.data);
      } else {
        throw Exception("فشل الطلب: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("خطأ أثناء جلب المفضلة: $e");
    }
  }
  // ---- operations ----
  //       Delete
  Future<FormOperationModel> removeFromFavorites(String token, int itemId) async {
  try {
    final response = await dio.delete(
      "$server/favorites/$itemId",
      options: Options(
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      ),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return FormOperationModel.fromJson(response.data);
    } else {
      throw Exception("فشل الحذف من المفضلة: ${response.statusCode}");
    }
  } on DioException catch (e) {
    
    if (e.response != null) {
      throw Exception("خطأ من السيرفر: ${e.response?.statusCode} - ${e.response?.data}");
    } else {
      throw Exception("فشل الاتصال بالسيرفر: ${e.message}");
    }
  }
}
 //       Add
 // احتمال يكون المودل بدو تغيير !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
   Future<FormOperationModel> AddFromFavorites(String token, int itemId) async {
  try {
    final response = await dio.post(
      "$server/favorites/$itemId",
      options: Options(
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      ),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return FormOperationModel.fromJson(response.data);
    } else {
      throw Exception("فشل الحذف من المفضلة: ${response.statusCode}");
    }
  } on DioException catch (e) {
    
    if (e.response != null) {
      throw Exception("خطأ من السيرفر: ${e.response?.statusCode} - ${e.response?.data}");
    } else {
      throw Exception("فشل الاتصال بالسيرفر: ${e.message}");
    }
  }
}

}