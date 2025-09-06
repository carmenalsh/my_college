import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/widget/auth/custom_button.dart';

class NewPasswordBackground extends StatelessWidget {
  final bool obscurePassword;
  final VoidCallback onToggleVisibility;
  final VoidCallback onSubmit;
  NewPasswordBackground(
      {super.key,
      required this.obscurePassword,
      required this.onToggleVisibility,
      required this.onSubmit});
  static TextEditingController password = TextEditingController();
  static TextEditingController passwordConfirmation = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final inputTheme = Theme.of(context).inputDecorationTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            'كلمة المرور',
            style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSecondary,
                fontSize: 28),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
          controller: password,
          obscureText: obscurePassword,
          textAlign: TextAlign.right,
          decoration: InputDecoration(
            hintText: '...ادخل كلمة المرور الخاصة بك',
            contentPadding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 10), 
            isDense: true,
            hintStyle: inputTheme.hintStyle,
            filled: inputTheme.filled,
            fillColor: inputTheme.fillColor,
            border: inputTheme.border,
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: IconButton(
                icon: Icon(
                    color:
                        isDark ? AppColors.textfielcolor : AppColors.iconColor,
                    obscurePassword ? Icons.visibility_off : Icons.visibility),
                onPressed: onToggleVisibility,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 6,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            "تأكيد كلمة المرور",
            style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).colorScheme.onSecondary,
                fontSize: 28),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
          controller: passwordConfirmation,
          obscureText: obscurePassword,
          textAlign: TextAlign.right,
          decoration: InputDecoration(
            hintText: "...ادخل كلمة المرور مرة أخرى",
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            isDense: true,
            hintStyle: inputTheme.hintStyle,
            filled: inputTheme.filled,
            fillColor: inputTheme.fillColor,
            border: inputTheme.border,
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 5.0),
              child: IconButton(
                icon: Icon(
                    color:
                        isDark ? AppColors.textfielcolor : AppColors.iconColor,
                    obscurePassword ? Icons.visibility_off : Icons.visibility),
                onPressed: onToggleVisibility,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 12.6,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: CustomButton(
            text: 'تأكيد الأدخال',
            onPressed: onSubmit,
          ),
        ),
      ],
    );
  }
}
