import 'dart:convert';

class ResendOtpModel {
  String? email;
  ResendOtpModel({
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
    };
  }

  factory ResendOtpModel.fromMap(Map<String, dynamic> map) {
    return ResendOtpModel(
      email: map['email'] != null ? map['email'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ResendOtpModel.fromJson(String source) => ResendOtpModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
