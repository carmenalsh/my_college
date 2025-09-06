import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:my_college/main.dart';
import 'package:my_college/model/authe/email_verify_model.dart';
import 'package:my_college/model/authe/forgetpass_email_model.dart';
import 'package:my_college/model/authe/login_model.dart';
import 'package:my_college/model/authe/resend_otp_model.dart';
import 'package:my_college/model/authe/reset_password_model.dart';
import 'package:my_college/model/authe/signup_model.dart';

class AuthService {

  //String server = "http://192.168.137.224/api/doctor";
  String server = "http://192.168.242.187/api/doctor";
  //String server = "http://192.168.1.107/api/doctor";
  Dio dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 10),
      validateStatus: (status) {
        return status != null && status < 500;
      },
    ),
  );
  login({required LoginModel model}) async {
    Response response = await dio.post(
      "$server/login",
      data: model.toJson(),
    );
    if (response.statusCode == 200) {
     await prefs.setString("token", response.data["token"]);
      await prefs.setString('name', response.data['name']);
      return null;
    } else if (response.statusCode == 422) {
      print("فشل تسجيل الدخول: ${response.data}");
      return response.data;
    }

    throw Exception('Login failed with status: ${response.statusCode}');
  }

  signup({required SignupModel model}) async {
    Response response = await dio.post(
      "$server/register",
      data: model.toJson(),
    );
    print("تم التسجيل: ${response.data}");
    if (response.statusCode == 201) {
      return null;
    } else if (response.statusCode == 422) {
      print("فشل انشاء الحساب : ${response.data}");
      return response.data;
    }
    throw Exception('Login failed with status: ${response.statusCode}');
  }

  Future<dynamic> verifyEmail({required EmailVerifyModel model}) async {
    Response response = await dio.post(
      '$server/verifyOtp',
      data: model.toJson(),
    );
    print("Sending email: ${model.email}, otp: ${model.otpCode}");

    final data = response.data;
    print(data['title']); 
    return data;
  }

  ResendOTP({required ResendOtpModel model}) async {
    Response response = await dio.post(
      '$server/resendOtp',
      data: model.toJson(),
    );
    final data = response.data;
    print("Resend OTP Response: $data");

    return data;
  }

  forgetPasswordEmail ({required ForgetpassEmailModel model}) async {
      Response response = await dio.post(
      '$server/forgetPassword/sendOtp',
      data: model.toJson(),
    );
    final data = response.data;
    print("Resend OTP Response: $data");
    if (response.statusCode == 200) {
      return null;
    } else if (response.statusCode == 422) {
      print("البريد الإلكتروني المحدد غير صالح: ${response.data}");
      return response.data;
    }
    throw Exception('Login failed with status: ${response.statusCode}');
  }
  Future<dynamic>forgetPasswordEmailVerify({required EmailVerifyModel model}) async {
    Response response = await dio.post(
      '$server/forgetPassword/verifyOtp',
      data: model.toJson(),
    );
    final data = response.data;
    print("OTP Response: $data");

    return data;
  }
    passResendOTP({required ResendOtpModel model}) async {
      Response response = await dio.post(
      '$server/forgetPassword/resendOtp',
      data: model.toJson(),
    );
    final data = response.data;
    print("Resend OTP Response: $data");

    return data;
    }
    resetPassword ({required ResetPasswordModel model}) async {
      Response response = await dio.post(
      '$server/forgetPassword/resetPassword',
      data: model.toJson(),
    );
     final data = response.data;
    print("📩 Resend OTP Response: $data");

  if (response.statusCode == 200) {
    
      return null;
    } else if (response.statusCode == 422) {
      print("فشل تسجيل الدخول: ${response.data}");
      return response.data;
    }

    throw Exception('Login failed with status: ${response.statusCode}');
    }
}
