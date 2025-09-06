import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';

class SignupFields extends StatelessWidget {
  final bool obscurePassword;
  String selectedGovernorate;
  final VoidCallback togglePasswordVisibility;
  final ValueChanged<String?> onChanged;
  SignupFields({
    super.key,
    required this.obscurePassword,
    required this.selectedGovernorate,
    required this.onChanged,
    required this.togglePasswordVisibility,
  });
  final List<String> governorates = const [
    'دمشق',
    'ريف دمشق',
    'حلب',
    'حمص',
    'حماة',
    'اللاذقية',
    'طرطوس',
    'درعا',
    'السويداء',
    'القنيطرة',
    'الرقة',
    'دير الزور',
    'الحسكة',
    'إدلب',
  ];

  static TextEditingController doctoremail = TextEditingController();
  static TextEditingController governorate = TextEditingController();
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
          const SizedBox(height: 3),
          TextField(
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
            textAlign: TextAlign.right,
            controller: doctoremail,
            decoration: InputDecoration(
              hintText: '...ادخل بريدك للتسجيل',
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 10),
              isDense: true,
              hintStyle: inputTheme.hintStyle,
              filled: inputTheme.filled,
              fillColor: inputTheme.fillColor,
              border: inputTheme.border,
            ),
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'مكان الإقامة',
              style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.onSecondary,
                  fontSize: 26),
            ),
          ),
          const SizedBox(height: 3),
          Container(
            decoration: BoxDecoration(
              color: inputTheme.fillColor ?? const Color(0xFFF1F1F1),
              borderRadius: BorderRadius.circular(40),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value:
                      selectedGovernorate.isNotEmpty ? selectedGovernorate : null,
                  hint: Text(
                    '...ادخل مكان الاقامة الخاص بك',
                    style: inputTheme.hintStyle,
                    textAlign: TextAlign.right,
                  ),
                  items: governorates.map((String governorate) {
                    return DropdownMenuItem<String>(
                      value: governorate,
                      child: Text(
                        governorate,
                      ),
                    );
                  }).toList(),
                  onChanged: onChanged,
                  icon:  Icon(
                    Icons.keyboard_arrow_down,
                    color:  isDark ? AppColors.textfielcolor:AppColors.iconColor,
                  ),
                  iconEnabledColor: Colors.grey,
                  dropdownColor: isDark ? AppColors.primaryDarkGrey:Colors.white,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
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
          const SizedBox(height: 3),
          TextField(
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
            obscureText: obscurePassword,
            controller: password,
            textAlign: TextAlign.right,
            decoration: InputDecoration(
              hintText: '...ادخل كلمة مرور قوية',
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
                    color: isDark ? AppColors.textfielcolor:AppColors.iconColor,
                      obscurePassword ? Icons.visibility_off : Icons.visibility),
                  onPressed: togglePasswordVisibility,
                ),
              ),
            ),
          ),
          // const SizedBox(height: 10),
        ],
      ),
    );
  }
}
