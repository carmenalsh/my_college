import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onPressed,
      child: text == "حساب جديد"
          ? Container(
              width: 170,
              height: 54,
              decoration: BoxDecoration(
                color:isDark?
                AppColors.primaryDarkBlue:
                AppColors.lightWithe,
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x29000000),
                    offset: Offset(0, 4),
                    blurRadius: 8,
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: Text(
                text,
                style: const TextStyle(color: AppColors.lightGrey, fontSize: 24),
              ),
            )
          : text == "تأكيد الأدخال"
              ? Container(
                  //width: 170,
                  height: 48,
                  decoration: BoxDecoration(
                    color: theme.primary,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x29000000),
                        offset: Offset(0, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    text,
                    style: TextStyle(color: Theme.of(context).scaffoldBackgroundColor, fontSize: 29),
                  ),
                )
              : Container(
                  width: 170,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.lightGrey,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x29000000),
                        offset: Offset(0, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    text,
                    style:  TextStyle(color: theme.onPrimary, fontSize: 24),
                  ),
                ),
    );
  }
}
