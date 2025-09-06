// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NumbersStatisticsItemModel {
  int doctorsCount;
  int groupsCount;
  int studentsCount;
  NumbersStatisticsItemModel({
      required this.doctorsCount,
      required this.groupsCount,
      required this.studentsCount});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'doctorsCount': doctorsCount,
      'groupsCount': groupsCount,
      'studentsCount': studentsCount,
    };
  }

  factory NumbersStatisticsItemModel.fromMap(Map<String, dynamic> map) {
    return NumbersStatisticsItemModel(
      doctorsCount: map['doctorsCount'] as int,
      groupsCount: map['groupsCount'] as int,
      studentsCount: map['studentsCount'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory NumbersStatisticsItemModel.fromJson(String source) => NumbersStatisticsItemModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
