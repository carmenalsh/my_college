// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ForgetpassEmailModel {
  String? email;
  ForgetpassEmailModel({
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
    };
  }

  factory ForgetpassEmailModel.fromMap(Map<String, dynamic> map) {
    return ForgetpassEmailModel(
      email: map['email'] != null ? map['email'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ForgetpassEmailModel.fromJson(String source) => ForgetpassEmailModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
