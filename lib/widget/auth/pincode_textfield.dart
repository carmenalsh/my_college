import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PincodeTextfield extends StatelessWidget {
  final void Function(String)? onChanged;
  final void Function(String)? onCompleted;
  const PincodeTextfield({super.key, this.onChanged, this.onCompleted});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return PinCodeTextField(
      appContext: context,
      length: 6,
      obscureText: false,
      animationType: AnimationType.fade,
      keyboardType: TextInputType.number,
      backgroundColor: Colors.transparent,
      cursorColor:
          isDark ? AppColors.primaryDarkBlue : AppColors.primaryLightBlue,
      textStyle: TextStyle(
        color: isDark ? AppColors.titleDarkTheme : AppColors.lightDGrey,
        fontSize: 30,
      ),
      pinTheme: PinTheme(
        shape: PinCodeFieldShape.box,
        borderRadius: BorderRadius.circular(8),
        fieldHeight: 55,
        fieldWidth: 50,
        inactiveFillColor:
            isDark ? AppColors.primaryDarkGrey : AppColors.lightPinCode,
        inactiveColor: Colors.transparent,
        activeColor: Colors.transparent,
        selectedColor:
            isDark ? AppColors.primaryDarkBlue : AppColors.primaryLightBlue,
        selectedFillColor:
            isDark ? AppColors.primaryDarkGrey : AppColors.lightPinCode,
        activeFillColor:
            isDark ? AppColors.primaryDarkGrey : AppColors.lightPinCode,
      ),
      animationDuration: const Duration(milliseconds: 300),
      enableActiveFill: true,
      onChanged: onChanged,
      onCompleted: onCompleted,
    );
  }
}
