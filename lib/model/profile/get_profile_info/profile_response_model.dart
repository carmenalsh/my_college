// profile_response_model.dart
import 'package:my_college/model/profile/get_profile_info/head_model.dart';
import 'package:my_college/model/profile/get_profile_info/main_info_model.dart';

class ProfileResponseModel {
  final HeadModel head;
  final MainInfoModel main;
  final int statusCode;

  const ProfileResponseModel({
    required this.head,
    required this.main,
    required this.statusCode,
  });

  factory ProfileResponseModel.fromMap(Map<String, dynamic> json) {
    return ProfileResponseModel(
      head: HeadModel.fromJson(json['head']),
      main: MainInfoModel.fromJson(json['main']),
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'head': head.toJson(),
      'main': main.toJson(),
      'statusCode': statusCode,
    };
  }

  /// copyWith لنسخ النموذج مع قيم جديدة
  ProfileResponseModel copyWith({
    HeadModel? head,
    MainInfoModel? main,
    int? statusCode,
  }) {
    return ProfileResponseModel(
      head: head ?? this.head,
      main: main ?? this.main,
      statusCode: statusCode ?? this.statusCode,
    );
  }
}
