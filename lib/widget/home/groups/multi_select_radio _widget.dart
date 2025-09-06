// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/final%20interview/interview_info_model.dart';
import 'package:my_college/services/groups/group_details_service.dart';

class MultiSelectRadio extends StatefulWidget {
  final int groupId;
  final String token;
  final Function(List<int>) onSelectionChanged;
  const MultiSelectRadio({
    Key? key,
    required this.groupId,
    required this.token,
    required this.onSelectionChanged,
  }) : super(key: key);
  @override
  _MultiSelectRadioState createState() => _MultiSelectRadioState();
}

class _MultiSelectRadioState extends State<MultiSelectRadio> {
  List<int> selectedOptions = [];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FutureBuilder<InterviewInfoModel>(
        future: GroupDetailsService()
            .getFinalInterviewDetails(widget.token, widget.groupId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("فشل في جلب البيانات"));
          }
          final interviewDetails = snapshot.data!;
          return Column(
            children: interviewDetails.main.members.map((member) {
              bool isSelected = selectedOptions.contains(member.id);
              return InkWell(
                onTap: () {
                  setState(() {
    if (isSelected) {
      selectedOptions.remove(member.id);
    } else {
      selectedOptions.add(member.id);
    }
    // هون نخبر الـ parent بالقائمة الجديدة
    widget.onSelectionChanged(selectedOptions);
  });
                  // setState(() {
                  //   if (isSelected) {
                  //     selectedOptions.remove(member.id);
                  //   } else {
                  //     selectedOptions.add(member.id);
                  //   }
                  //   widget.onSelectionChanged(selectedOptions);
                  // });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 5),
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.lightWitheGrey,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(member.name,
                          style: TextStyle(
                              fontSize: 16, color: AppColors.textLightBlack)),
                    ),
                    SizedBox(width: 8),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? isDark
                                  ? AppColors.primaryDarkBlue
                                  : AppColors.primaryLightBlue
                              : AppColors.radioColor,
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? isDark
                                    ? AppColors.primaryDarkBlue
                                    : AppColors.primaryLightBlue
                                : AppColors.radioColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          );
        });
  }
}
