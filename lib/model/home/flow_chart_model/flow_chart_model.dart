// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class FlowChartModel {
  final String form1;
  final String form2;
  final String interviews;
  final String studentsCount;

  FlowChartModel({required this.form1, required this.form2, required this.interviews, required this.studentsCount});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'form1': form1,
      'form2': form2,
      'interviews': interviews,
      'studentsCount': studentsCount,
    };
  }

  factory FlowChartModel.fromMap(Map<String, dynamic> map) {
    return FlowChartModel(
      form1: map['form1'] as String,
      form2: map['form2'] as String,
      interviews: map['interviews'] as String,
      studentsCount: map['studentsCount'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory FlowChartModel.fromJson(String source) => FlowChartModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
