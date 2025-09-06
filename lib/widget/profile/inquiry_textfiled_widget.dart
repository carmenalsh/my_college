import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';

class MessageInputField extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback? onSend;
  final VoidCallback? onInquiry;

  const MessageInputField({
    Key? key,
    required this.controller,
    this.onSend,
    this.onInquiry,
  }) : super(key: key);

  @override
  State<MessageInputField> createState() => _MessageInputFieldState();
}

class _MessageInputFieldState extends State<MessageInputField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryBlue = const Color(0xFF2DB0FF);
    final Color bgGray = const Color(0xFFF1F1F1);
    final Color borderGray = const Color(0xFFB6B2B2);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // الحقل المغلف بـ InkWell
        InkWell(
          onTap: () {
            FocusScope.of(context).requestFocus(_focusNode);
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.profileTextFiled,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isFocused ? primaryBlue : Colors.transparent,
                width: 2,
              ),
            ),
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              textDirection: TextDirection.rtl,
              minLines: 1,
              maxLines: 4,
              style: const TextStyle(fontSize: 14),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none, // إزالة البوردر الأزرق الافتراضي
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                hintText:
                    "اكتب المشكلة الذي تريدها ليتم الرد عليها من قبل رئيس قسم البرمجيات",
                hintTextDirection: TextDirection.rtl,
                fillColor: AppColors.profileTextFiled,
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // الأزرار
        Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // زر الإرسال
            InkWell(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 38, vertical: 1),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.primaryDarkBlue
                      : AppColors.borderContainerBlueL,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "ارسال",
                  style: TextStyle(
                    fontSize: 20,
                    color: isDark
                        ? AppColors.textLightBlack
                        : AppColors.lightWithe,
                  ),
                ),
              ),
              onTap: () {},
            ),
            const SizedBox(width: 8),
            InkWell(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      width: 2,
                      color: isDark
                          ? AppColors.primaryDarkBlue
                          : AppColors.borderContainerBlueL,
                    )),
                child: Text(
                  "الاستفسارات",
                  style: TextStyle(
                    fontSize: 20,
                    color: isDark
                        ? AppColors.primaryDarkBlue
                        : AppColors.borderContainerBlueL,
                  ),
                ),
              ),
              onTap: () {},
            ),
          ],
        ),
      ],
    );
  }
}
