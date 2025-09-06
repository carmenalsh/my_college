import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class SignupModel {
  String? email;
  String? governorate;
  String? password;
  SignupModel({
    required this.email,
    required this.governorate,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'governorate': governorate,
      'password': password,
    };
  }

  factory SignupModel.fromMap(Map<String, dynamic> map) {
    return SignupModel(
      email: map['email'] != null ? map['email'] as String : null,
      governorate: map['governorate'] != null ? map['governorate'] as String : null,
      password: map['password'] != null ? map['password'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SignupModel.fromJson(String source) => SignupModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
