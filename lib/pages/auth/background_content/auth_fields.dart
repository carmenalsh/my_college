// lib/widgets/auth_fields.dart

import 'package:flutter/material.dart';
import 'login_fields.dart';
import 'signup_fields.dart';

class AuthFields extends StatelessWidget {
  final bool isLoginSelected;
  final bool obscurePassword;
  final VoidCallback togglePasswordVisibility;
  final VoidCallback goToForgetPassword;
  String selectedGovernorate;
  final ValueChanged<String?> onGovernorateChanged;
   AuthFields({
    super.key,
    required this.isLoginSelected,
    required this.obscurePassword,
    required this.togglePasswordVisibility,
    required this.goToForgetPassword,
     required this.selectedGovernorate,
      required this.onGovernorateChanged,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      switchInCurve: Curves.easeInOut,
      switchOutCurve: Curves.easeInOut,
      child: isLoginSelected
          ? LoginFields(
              key: const ValueKey('login'),
              obscurePassword: obscurePassword,
              togglePasswordVisibility: togglePasswordVisibility,
              goToForgetPassword: goToForgetPassword,
            )
          : SignupFields(
              key: const ValueKey('signup'),
              obscurePassword: obscurePassword,
              selectedGovernorate: selectedGovernorate,
          onChanged: onGovernorateChanged, togglePasswordVisibility : togglePasswordVisibility,
            ),
    );
  }
}
