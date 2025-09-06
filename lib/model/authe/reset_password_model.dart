// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ResetPasswordModel {
  String? email;
  String? password;
  String? passwordConfirmation;
  ResetPasswordModel({
    required this.passwordConfirmation,
    required this.password,
     required this.email,
  });

  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    };
  }

  factory ResetPasswordModel.fromMap(Map<String, dynamic> map) {
    return ResetPasswordModel(
      email: map['email'] != null ? map['email'] as String : null,
      password: map['password'] != null ? map['password'] as String : null,
      passwordConfirmation: map['password_confirmation'] != null ? map['password_confirmation'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory ResetPasswordModel.fromJson(String source) => ResetPasswordModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
