import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/notification/notification_count_model.dart';
import 'package:my_college/model/notification/notification_list_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotifictionService {

//  String server = "http://192.168.137.224/api/doctor";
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
  // Get Count
  Future<NotificationCountModel> getNotificationCount(String token) async{
     try {
      final response = await dio.get(
        '$server/notification/countNotifications',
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
        return NotificationCountModel.fromMap(response.data);
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }

  // Get Notification List 
  Future<List<NotificationListModel>> getNotificationList(String token) async{
     try {
      final response = await dio.get(
        '$server/notification/showNotifications',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
        final List data = response.data;
        print("عدد الغروبات: ${data.length}");
        print("Response status: ${response.statusCode}");
        print("Response data: ${response.data}");
       return data.map((e) => NotificationListModel.fromMap(e)).toList();
      } else {
        throw Exception("فشل بجلب البيانات: ${response.statusCode}");
      }
    } on DioException catch (e) {
      print("Dio error: ${e.response?.data}");
      throw Exception("فشل بجلب البيانات");
    }
  }
}