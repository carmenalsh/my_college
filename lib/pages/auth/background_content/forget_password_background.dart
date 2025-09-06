import 'package:flutter/material.dart';
import 'package:my_college/widget/auth/custom_button.dart';

class ForgetPasswordBackground extends StatelessWidget {
  final VoidCallback onConfirm;
  const ForgetPasswordBackground({super.key, required this.onConfirm});

  static TextEditingController doctoremail = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final inputTheme = Theme.of(context).inputDecorationTheme;
    return Column(
      children: [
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
        const SizedBox(height: 12),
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
        const SizedBox(
          height: 85,
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: CustomButton(
            text: 'تأكيد الأدخال',
            onPressed: onConfirm,
          ),
        ),
      ],
    );
  }
}
