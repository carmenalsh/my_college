import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/authe/resend_otp_model.dart';
import 'package:my_college/services/auth_service.dart';
import 'package:my_college/widget/auth/custom_button.dart';
import 'package:my_college/widget/auth/pincode_textfield.dart';
import 'package:my_college/widget/show_overlay_message.dart';

class EmailVerifyBackground extends StatefulWidget {
  final String email;
  final void Function(String otpCode) onConfirmPressed;
  const EmailVerifyBackground(
      {super.key, required this.email, required this.onConfirmPressed});

  @override
  State<EmailVerifyBackground> createState() => _EmailVerifyBackgroundState();
}

class _EmailVerifyBackgroundState extends State<EmailVerifyBackground> {
  String otpCode = '';
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Container(
            height: 41,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primaryDarkGrey
                  : AppColors.secondaryLightBlue,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Center(
              child: Text(
                "نحن نقوم باجراء احترازي فقط",
                style: TextStyle(
                    fontSize: 28, color: Theme.of(context).primaryColor),
              ),
            ),
          ),
        ),
        // const SizedBox(
        //   height: 10,
        // ),
        Align(
            alignment: Alignment.centerRight,
            child: Text(
              "ادخل الرمز",
              style: TextStyle(
                  color: Theme.of(context).colorScheme.onSecondary,
                  fontSize: 32),
            )),
        PincodeTextfield(
          onChanged: (value) {
            setState(() {});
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
                final result = await AuthService().ResendOTP(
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
        const SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: CustomButton(
            key: const ValueKey("email_verify_confirm"),
            text: "تأكيد الأدخال",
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
