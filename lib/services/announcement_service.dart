import 'dart:io';

import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/announcement/announcement_list_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AnnouncementService {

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
// File 
  Future<AnnouncementListModel> getAllFileAnnouncements(String token) async{
 print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/announcement/showAllFile',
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
        return AnnouncementListModel.fromMap(response.data);
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }
  Future<AnnouncementListModel> getDoctorFileAnnouncements(String token) async{
 print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/announcement/showDoctorFile',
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
        return AnnouncementListModel.fromMap(response.data);
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }
  // Image
  Future<AnnouncementListModel> getAllImageAnnouncements(String token) async{
 print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/announcement/showAllImage',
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
        return AnnouncementListModel.fromMap(response.data);
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }

  Future<AnnouncementListModel> getDoctorImageAnnouncements(String token) async{
 print("Token قبل الاستدعاء: $token");

    try {
      final response = await dio.get(
        '$server/announcement/showDoctorImage',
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
        return AnnouncementListModel.fromMap(response.data);
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }
  // Downloud
  Future<File> downloadAnnouncement(String token, int announcementId) async {
    final url = "$server/announcement/downloadAnnouncement/$announcementId";

    try {
     
      Directory dir = await getApplicationDocumentsDirectory();
      String savePath = "${dir.path}/attachment_$announcementId.pdf"; 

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