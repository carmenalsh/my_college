import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';

class AuthToggleButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  const AuthToggleButton({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 176,
        height: 41,
        decoration: BoxDecoration(
          color: isDark
              ? isSelected
                  ? AppColors.primaryDarkGrey
                  : AppColors.primaryDarkGrey
              : isSelected
                  ? const Color(0xffE2F4FC)
                  : const Color(0xffF1F1F1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isDark
                ? isSelected
                    ? AppColors.primaryDarkBlue
                    : AppColors.notSelectedcolor
                : isSelected
                    ? const Color(0xff29B6F6)
                    : const Color(0xffACACAC),
            fontSize: 26,
          ),
        ),
      ),
    );
  }
}
