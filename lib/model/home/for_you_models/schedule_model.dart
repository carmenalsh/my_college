import 'package:my_college/model/home/for_you_models/form_item_model.dart';

class ScheduleModel {
  final FormItem form1;
  final FormItem form2;
  final FormItem interview;
  final int statusCode;

  ScheduleModel({
    required this.form1,
    required this.form2,
    required this.interview,
    required this.statusCode,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      form1: FormItem.fromJson(json['form1']),
      form2: FormItem.fromJson(json['form2']),
      interview: FormItem.fromJson(json['interview']),
      statusCode: json['statusCode'],
    );
  }
}
