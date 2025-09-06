import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/groups/filter/finalInterviews_model.dart';
import 'package:my_college/model/groups/filter/groups_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GroupsService {
  
  //String server = "http://192.168.137.224/api/doctor";
  String server = "http://192.168.242.187/api/doctor";
  //String server = "http://192.168.1.107/api/doctor";
  Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 30), 
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
  );
  final token = getIt<SharedPreferences>().getString("token");
  Future<List<GroupsModel>> getAllGroupsInfo(String token) async {
    print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/groups/showALlGroups',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        List data = response.data;
        print("عدد الغروبات: ${data.length}");
        print("Response status: ${response.statusCode}");
        print("Response data: ${response.data}");
        return (response.data as List)
            .map((group) => GroupsModel.fromMap(group))
            .toList();
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }

  Future<List<GroupsModel>> getAllFormRequests(String token) async {
    print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/groups/showDoctorGroups',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        List data = response.data;
        print("عدد الغروبات: ${data.length}");
        print("Response status: ${response.statusCode}");
        print("Response data: ${response.data}");
        return (response.data as List)
            .map((group) => GroupsModel.fromMap(group))
            .toList();
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }

  Future<List<FinalinterviewsModel>> getFinalinterviews(String token) async {
    print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/groups/showDoctorInterviewGroups',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        List data = response.data;
        print("عدد الغروبات: ${data.length}");
        print("Response status: ${response.statusCode}");
        print("Response data: ${response.data}");
        return (response.data as List)
            .map((group) => FinalinterviewsModel.fromMap(group))
            .toList();
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }
  Future<List<FinalinterviewsModel>> searchGroups(String token, String query) async {
  try {
    final response = await dio.post(
      "$server/groups/searchGroupInterview", 
      data: {"search": query}, 
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      ),
    );

    if (response.statusCode == 200) {
      final List data = response.data;
      return data.map((e) => FinalinterviewsModel.fromMap(e)).toList();
    } else {
      throw Exception("فشل البحث: ${response.statusCode}");
    }
  } catch (e) {
    throw Exception("خطأ بالاتصال: $e");
  }
}

}
