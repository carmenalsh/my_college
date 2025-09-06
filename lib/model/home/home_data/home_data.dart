import 'package:my_college/model/home/NumbersStatistics_models/numbers_statistics_model.dart';
import 'package:my_college/model/home/announcements_models/announcements_model.dart';
import 'package:my_college/model/home/flow_chart_model/flow_chart_model.dart';
import 'package:my_college/model/home/for_you_models/schedule_model.dart';
import 'package:my_college/model/notification/notification_count_model.dart';

class HomeData {
  final ScheduleModel info;
  final AnnouncementsModel announcements;
  final NumbersStatisticsModel data;
  final FlowChartModel flowchart;
  final NotificationCountModel notificationCount;
  final String userName;

  HomeData({
    required this.info,
    required this.announcements,
    required this.data,
    required this.flowchart,
    required this.notificationCount,
    required this.userName,
  });
}
