import 'package:my_college/model/conversation/start_messaging/users_model.dart';

class UsersResponse {
  final List<User> all;
  final List<User> adminGroups;
  final int statusCode;

  UsersResponse({
    required this.all,
    required this.adminGroups,
    required this.statusCode,
  });

  factory UsersResponse.fromJson(Map<String, dynamic> json) {
    return UsersResponse(
      all: (json['all'] as List<dynamic>)
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
      adminGroups: (json['adminGroups'] as List<dynamic>)
          .map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
      statusCode: json['statusCode'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'all': all.map((e) => e.toJson()).toList(),
      'adminGroups': adminGroups.map((e) => e.toJson()).toList(),
      'statusCode': statusCode,
    };
  }
}
