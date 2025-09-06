import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class EmailVerifyModel {
  String? email;
  String? otpCode;
  EmailVerifyModel({
    required this.otpCode,
    required this.email,
  });

  
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'otp_code': otpCode,
    };
  }

  factory EmailVerifyModel.fromMap(Map<String, dynamic> map) {
    return EmailVerifyModel(
      email: map['email'] != null ? map['email'] as String : null,
      otpCode: map['otp_code'] != null ? map['otp_code'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory EmailVerifyModel.fromJson(String source) => EmailVerifyModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
