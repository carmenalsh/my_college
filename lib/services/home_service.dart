import 'dart:ffi';

import 'package:dio/dio.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/model/home/NumbersStatistics_models/numbers_statistics_model.dart';
import 'package:my_college/model/home/announcements_models/announcements_model.dart';
import 'package:my_college/model/home/flow_chart_model/flow_chart_model.dart';
import 'package:my_college/model/home/for_you_models/schedule_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeService {

  //String server = "http://192.168.137.224/api/doctor";
  String server = "http://192.168.242.187/api/doctor";
  //String server = "http://192.168.1.107/api/doctor";
  Dio dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 30), 
    receiveTimeout: const Duration(seconds: 10),
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
  );
  final token = getIt<SharedPreferences>().getString("token");
  Future<ScheduleModel?> getInfoForYou(String token) async {
    try {
      final response = await dio.get(
        '$server/home/showFormDates',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final model = ScheduleModel.fromJson(response.data);
      return model;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
   Future<AnnouncementsModel?> getAnnouncements(String token) async {
    try {
      final response = await dio.get(
        '$server/home/announcementStatistics',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final model = AnnouncementsModel.fromMap(response.data);
      return model;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
     Future<NumbersStatisticsModel?> getNumbersStatistics(String token) async {
    try {
      final response = await dio.get(
        '$server/home/showNumbersStatistics',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final model = NumbersStatisticsModel.fromMap(response.data);
      return model;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
  Future<FlowChartModel?> getFlowChartStatistics(String token) async {
    try {
      final response = await dio.get(
        '$server/home/showFlowChartStatistics',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      final model = FlowChartModel.fromMap(response.data);
      return model;
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}
