import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class NotificationCountModel {
  int count;
  NotificationCountModel({
    required this.count,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
    };
  }

  factory NotificationCountModel.fromMap(Map<String, dynamic> map) {
    return NotificationCountModel(
      count: map['count'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificationCountModel.fromJson(String source) => NotificationCountModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
