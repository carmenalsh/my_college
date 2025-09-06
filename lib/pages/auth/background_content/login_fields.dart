import 'package:flutter/material.dart';

import '../../../core/colors/app_colors.dart';

class LoginFields extends StatelessWidget {
  final bool obscurePassword;
  final VoidCallback togglePasswordVisibility;
  final VoidCallback goToForgetPassword;

  LoginFields({
    super.key,
    required this.obscurePassword,
    required this.togglePasswordVisibility,
    required this.goToForgetPassword,
  });
  static TextEditingController doctoremail = TextEditingController();
  static TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final inputTheme = Theme.of(context).inputDecorationTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      child: Column(
        key: key,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'البريد الإلكتروني',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSecondary,
                  fontSize: 26),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
            controller: doctoremail,
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: '...ادخل البريد الخاص بك',
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              isDense: true,
              hintStyle: inputTheme.hintStyle,
              filled: inputTheme.filled,
              fillColor: inputTheme.fillColor,
              border: inputTheme.border,
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'كلمة المرور',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSecondary,
                  fontSize: 26),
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
              filled: inputTheme.filled,
              fillColor: inputTheme.fillColor,
              border: inputTheme.border,
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 5.0),
                child: IconButton(
                  icon: Icon(
                    color:  isDark ? AppColors.textfielcolor:AppColors.iconColor,
                      obscurePassword ? Icons.visibility_off : Icons.visibility),
                  onPressed: togglePasswordVisibility,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: goToForgetPassword,
              child: Text('نسيت كلمة المرور؟',
                  style: TextStyle(
                      fontSize: 16,
                      color: Theme.of(context).colorScheme.primary)),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
