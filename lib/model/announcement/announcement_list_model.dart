import 'package:my_college/model/announcement/announcement_info_model.dart';

class AnnouncementListModel {
  final List<AnnouncementInfoModel> latestAnnouncements;
  final List<AnnouncementInfoModel> oldAnnouncements;
  final int count;
  final int statusCode;

  AnnouncementListModel({
    required this.latestAnnouncements,
    required this.oldAnnouncements,
    required this.count,
    required this.statusCode,
  });

  factory AnnouncementListModel.fromMap(Map<String, dynamic> json) {
    return AnnouncementListModel(
      latestAnnouncements: (json['latest_announcements'] as List)
          .map((e) => AnnouncementInfoModel.fromJson(e))
          .toList(),
      oldAnnouncements: (json['old_announcements'] as List)
          .map((e) => AnnouncementInfoModel.fromJson(e))
          .toList(),
      count: json['count'],
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'latest_announcements':
          latestAnnouncements.map((e) => e.toJson()).toList(),
      'old_announcements': oldAnnouncements.map((e) => e.toJson()).toList(),
      'count': count,
      'statusCode': statusCode,
    };
  }
}
