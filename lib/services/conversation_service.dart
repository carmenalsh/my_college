import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/conversation/start_messaging/show_user_to_messaging_model.dart';
import 'package:my_college/model/form/form_operation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ConversationService {
  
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
  Future<UsersResponse?> getUsersToMessaging(String token) async {
    try {
      final response = await dio.get(
        '$server/conversation/showConversationOption',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return UsersResponse.fromJson(response.data);
      } else {
        print('Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception: $e');
      return null;
    }
  }
  Future<FormOperationModel?> createConversation(int userId,String token) async {
    try {

      final response = await dio.get(
        '$server/conversation/createConversation/$userId',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        ),
      );

      if (response.statusCode == 201) {
        return FormOperationModel.fromJson(response.data);
      } else {
        print('Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception: $e');
      return null;
    }
  }
}