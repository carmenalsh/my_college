import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/authe/resend_otp_model.dart';
import 'package:my_college/services/auth_service.dart';
import 'package:my_college/widget/auth/custom_button.dart';
import 'package:my_college/widget/auth/pincode_textfield.dart';
import 'package:my_college/widget/show_overlay_message.dart';

class PassEmailVerifyCode extends StatefulWidget {
  final void Function(String otpCode) onConfirmPressed;
  final String email;
  PassEmailVerifyCode(
      {super.key, required this.email, required this.onConfirmPressed});

  @override
  State<PassEmailVerifyCode> createState() => _PassEmailVerifyCodeState();
}

class _PassEmailVerifyCodeState extends State<PassEmailVerifyCode> {
  String otpCode = '';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            "ادخل الرمز",
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSecondary, fontSize: 32),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        PincodeTextfield(
          onChanged: (value) {
            setState(() {
              otpCode = value;
            });
          },
          onCompleted: (value) {
            setState(() {
              print("$value");
              otpCode = value; 
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () async {
                final result = await AuthService().passResendOTP(
                  model: ResendOtpModel(email: widget.email),
                );
                if (result != null && result['statusCode'] == 200) {
                  showOverlayMessage(
                    context,
                    result['title'] ?? "نجاح",
                    result['body'] ?? "تم إرسال رمز تحقق جديد.",
                    AlertType.success,
                  );
                } else {
                  showOverlayMessage(
                    context,
                    result['title'] ?? "فشل",
                    result['body'] ?? "تعذر إعادة إرسال الرمز.",
                    AlertType.error,
                  );
                }
              },
              child: Text("إعادة ارسال الرمز",
                  style: TextStyle(
                      fontSize: 22, color: Theme.of(context).primaryColor)),
            ),
            Text(
              "لم تستلم رمز بعد ؟",
              style: TextStyle(
                  color:
                      isDark ? AppColors.titleDarkTheme : AppColors.lightfield,
                  fontSize: 22),
            ),
          ],
        ),
        const SizedBox(height: 12.5),
        Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: CustomButton(
            text: 'تأكيد الأدخال',
            onPressed: () {
              print("otpCode: '$otpCode'");
              if (otpCode.trim().isEmpty || otpCode.length < 6) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("يرجى إدخال رمز التحقق")),
                );
                return;
              }
              widget.onConfirmPressed(otpCode);
            },
          ),
        ),
      ],
    );
  }
}
