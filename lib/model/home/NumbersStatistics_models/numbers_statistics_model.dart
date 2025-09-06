// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:my_college/model/home/NumbersStatistics_models/numbers_statistics_item_model.dart';

class NumbersStatisticsModel {
  NumbersStatisticsItemModel data;
  NumbersStatisticsModel({required this.data});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'data': data.toMap(),
    };
  }

  factory NumbersStatisticsModel.fromMap(Map<String, dynamic> map) {
    return NumbersStatisticsModel(
      data: NumbersStatisticsItemModel.fromMap(map['data'] as Map<String,dynamic>),
    );
  }

  String toJson() => json.encode(toMap());

  factory NumbersStatisticsModel.fromJson(String source) => NumbersStatisticsModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
