import 'package:my_college/model/favorits/favorits_item_model.dart';

class FavoritsModel {
 final int? count;
  final List<FavoritsItemModel> data; 
  final int? statusCode;

  FavoritsModel({
    this.count,
    this.data = const [],
    this.statusCode,
  });

  factory FavoritsModel.fromJson(Map<String, dynamic> json) {
    return FavoritsModel(
      count: json['count'],
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => FavoritsItemModel.fromJson(e))
              .toList() 
              ?? [], 
      statusCode: json['statusCode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'data': data.map((item) => item.toJson()).toList(),
      'statusCode': statusCode,
    };
  }
}

