import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/final%20interview/insert_garde_model.dart';
import 'package:my_college/model/groups/details/group_details_model.dart';
import 'package:my_college/model/final%20interview/interview_info_model.dart';
import 'package:my_college/pages/groups/groups_page.dart';
import 'package:my_college/services/groups/grade_operations_service.dart';
import 'package:my_college/services/groups/group_details_service.dart';
import 'package:my_college/widget/home/groups/build_marks_box_widget.dart';
import 'package:my_college/widget/home/groups/multi_select_radio%20_widget.dart';

class InfoInterviewsPage extends StatefulWidget {
  final int groupId;
  final String token;
  const InfoInterviewsPage(
      {super.key, required this.groupId, required this.token});

  @override
  State<InfoInterviewsPage> createState() => _InfoInterviewsPageState();
}

class _InfoInterviewsPageState extends State<InfoInterviewsPage> {
  final myController1 = TextEditingController();
  final myController2 = TextEditingController();
  final myController3 = TextEditingController();
  final myController4 = TextEditingController();
  bool isFirstClick = true;
  List<int> selectedStudentIds = [];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    String getTotalScore() {
      String stageScoreText = myController1.text + myController2.text;
      double? stageScore = double.tryParse(stageScoreText);

      String finalScoreText = myController3.text + myController4.text;
      double? finalScore = double.tryParse(finalScoreText);

      if (stageScore == null ||
          finalScore == null ||
          stageScore < 0 ||
          finalScore < 0) {
        return "--";
      }

      double total = stageScore + finalScore;

      if (total > 100) return "--";

      return total.toStringAsFixed(1);
    }

    Future<void> onSave() async {
      String totalScoreStr = getTotalScore();

      if (totalScoreStr == "--") {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("العلامة غير صالحة")),
        );
        return;
      }

      double totalScore = double.parse(totalScoreStr);

      String stageScoreText = myController1.text + myController2.text;
      double stageScore = double.parse(stageScoreText);

      String finalScoreText = myController3.text + myController4.text;
      double finalScore = double.parse(finalScoreText);

      InsertGardeModel model = InsertGardeModel(
        id: widget.groupId,
        presentationGrade: stageScore.toInt(),
        projectGrade: finalScore.toInt(),
        totalGrade: totalScore.toInt(),
        excludedIds: selectedStudentIds,
      );

      try {
        await GradeOperationsService().insertGrade(token, model);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("تم حفظ العلامات بنجاح ")),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("فشل حفظ العلامات: $e")),
        );
      }
    }

    @override
    void dispose() {
      myController1.dispose();
      myController2.dispose();
      myController3.dispose();
      myController4.dispose();
      super.dispose();
    }

    return Scaffold(
      //appBar: AppBar(title: Text("data"),),
      body: FutureBuilder<InterviewInfoModel>(
          future: GroupDetailsService()
              .getFinalInterviewDetails(widget.token, widget.groupId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError ||
                !snapshot.hasData ||
                snapshot.data == null) {
              return const Center(child: Text("فشل في جلب البيانات"));
            }
            final interviewDetails = snapshot.data!;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 29),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                            padding:
                                const EdgeInsets.only(left: 12, bottom: 12),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                size: 28,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack,
                              ),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            )),
                        Padding(
                          padding: const EdgeInsets.only(right: 12, bottom: 14),
                          child: Text(
                            "المقابلة النهائية",
                            style: TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(right: 13, top: 13),
                              child: Text(
                                "معلومات المقابلة",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.textLightBlack),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Expanded(
                              child: BorderContainer(
                                title: ": وقت المقابلة",
                                time:
                                    interviewDetails.interviewInformation.time,
                                timeColor: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightGrey,
                                borderColor: isDark
                                    ? AppColors.borderContainerBlueD
                                    : AppColors.borderContainerBlueL,
                                backgroundcolor: isDark
                                    ? AppColors.primaryDarkGrey
                                    : AppColors.lightWitheGrey,
                              ),
                            ),
                            Expanded(
                              child: BorderContainer(
                                title: ": يوم المقابلة",
                                time: interviewDetails.interviewInformation.day,
                                timeColor: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightGrey,
                                borderColor: isDark
                                    ? AppColors.borderContainerGreenD
                                    : AppColors.borderContainerGreenL,
                                backgroundcolor: isDark
                                    ? AppColors.primaryDarkGrey
                                    : AppColors.lightWitheGrey,
                              ),
                            ),
                            Expanded(
                              child: BorderContainer(
                                title: ": تاريخ المقابلة",
                                time:
                                    interviewDetails.interviewInformation.date,
                                timeColor: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightGrey,
                                borderColor: isDark
                                    ? AppColors.borderContainerYewlloD
                                    : AppColors.borderContainerYewlloL,
                                backgroundcolor: isDark
                                    ? AppColors.primaryDarkGrey
                                    : AppColors.lightWitheGrey,
                              ),
                            ),
                          ],
                        ),
                        Divider(
                          indent: 8.0,
                          endIndent: 8.0,
                          thickness: 1,
                          color: Colors.grey[200],
                        ),
                        Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.only(right: 13, top: 10),
                              child: Text(
                                "معلومات الغروب",
                                textAlign: TextAlign.right,
                                style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.textLightBlack),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                            padding: const EdgeInsets.only(right: 12, top: 12),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                SmallContainer(
                                  text: "رئيسية",
                                ),
                              ],
                            )),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isDark
                                      ? AppColors.borderContainerBlueD
                                      : AppColors.borderContainerBlueL,
                                  width: 2,
                                )),
                            child: Column(
                              children: [
                                RowsContainer(
                                  text: ": اسم الغروب",
                                  textColor: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack,
                                  pathImage: "lib/assets/images/menu.svg",
                                  infoGroup: interviewDetails.main.groupName,
                                ),
                                Divider(
                                  indent: 82.0,
                                  endIndent: 82.0,
                                  thickness: 1,
                                  color: isDark
                                      ? AppColors.primaryDarkGrey
                                      : AppColors.dividerColorL,
                                ),
                                RowsContainer(
                                  text: ": اسم الفكرة",
                                  textColor: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack,
                                  infoGroup: interviewDetails.main.projectTitle,
                                ),
                                Divider(
                                  indent: 82.0,
                                  endIndent: 82.0,
                                  thickness: 1,
                                  color: isDark
                                      ? AppColors.primaryDarkGrey
                                      : AppColors.dividerColorL,
                                ),
                                RowsContainer(
                                  text: ": مشرف الغروب",
                                  textColor: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack,
                                  pathImage: "lib/assets/images/yoga-3.svg",
                                  infoGroup: interviewDetails.main.leader,
                                ),
                                Divider(
                                  indent: 82.0,
                                  endIndent: 82.0,
                                  thickness: 1,
                                  color: isDark
                                      ? AppColors.primaryDarkGrey
                                      : AppColors.dividerColorL,
                                ),
                                RowsContainer(
                                  text: ":عدد الاعضاء",
                                  textColor: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack,
                                  pathImage:
                                      "lib/assets/images/group-1-svgrepo-com.svg",
                                  infoGroup: interviewDetails.main.membersCount,
                                ),
                                Divider(
                                  indent: 82.0,
                                  endIndent: 82.0,
                                  thickness: 1,
                                  color: isDark
                                      ? AppColors.primaryDarkGrey
                                      : AppColors.dividerColorL,
                                ),
                                RowsContainer(
                                  text: ": أعضاء الغروب",
                                  textColor: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack,
                                  pathImage: "lib/assets/images/theater-2.svg",
                                  groupMember: interviewDetails.main.members
                                      .map((m) => m.name)
                                      .join("، "),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                            padding: const EdgeInsets.only(right: 12, top: 12),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                SmallContainer(
                                  text: "مشروع",
                                ),
                              ],
                            )),
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 16, left: 12, right: 12),
                          child: Row(
                            textDirection: TextDirection.rtl,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  SvgPicture.asset(
                                      "lib/assets/images/teacher-svgrepo-com.svg"),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    "المشرف",
                                    style: TextStyle(
                                      color: isDark
                                          ? AppColors.textDarkTheme
                                          : AppColors.textLightBlack,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 21,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      interviewDetails.project.formSupervisor,
                                      style: const TextStyle(
                                        color: AppColors.textinfoGroup,
                                        fontSize: 18,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Container(
                                  height: 74,
                                  width: 2,
                                  color: isDark
                                      ? AppColors.textHomeGrey
                                      : AppColors.buttonLightGrey,
                                ),
                              ),
                              Column(
                                children: [
                                  const SizedBox(
                                    height: 2,
                                  ),
                                  SvgPicture.asset(
                                      "lib/assets/images/form-elements-svgrepo-com (1).svg"),
                                  const SizedBox(
                                    height: 6,
                                  ),
                                  Text(
                                    "استمارة 1",
                                    style: TextStyle(
                                      color: isDark
                                          ? AppColors.textDarkTheme
                                          : AppColors.textLightBlack,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 21,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Text(
                                      interviewDetails.project.form1Date,
                                      style: const TextStyle(
                                        color: AppColors.textinfoGroup,
                                        fontSize: 18,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Container(
                                  height: 74,
                                  width: 2,
                                  color: isDark
                                      ? AppColors.textHomeGrey
                                      : AppColors.buttonLightGrey,
                                ),
                              ),
                              Column(
                                children: [
                                  SvgPicture.asset(
                                      "lib/assets/images/idea-svgrepo-com.svg"),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    "استمارة 2",
                                    style: TextStyle(
                                      color: isDark
                                          ? AppColors.textDarkTheme
                                          : AppColors.textLightBlack,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 21,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      interviewDetails.project.form2Date,
                                      style: const TextStyle(
                                        color: AppColors.textinfoGroup,
                                        fontSize: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 13, top: 10),
                          child: Text(
                            "علامة الغروب",
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack),
                          ),
                        ),
                        Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  children: [
                                    SmallContainer2(text: "التقيم المرحلي"),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Row(
                                        children: [
                                          EditableBox(
                                            controller: myController1,
                                            onChanged: () {},
                                          ),
                                          EditableBox(
                                            controller: myController2,
                                            onChanged: () {},
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 18,
                                ),
                                Column(
                                  children: [
                                    SmallContainer2(text: "التقيم النهائي"),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Row(
                                        children: [
                                          EditableBox(
                                            controller: myController3,
                                            onChanged: () {},
                                          ),
                                          EditableBox(
                                            controller: myController4,
                                            onChanged: () {},
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 24,
                                ),
                                Column(
                                  children: [
                                    SmallContainer2(text: "العلامة"),
                                    const SizedBox(height: 25),
                                    ValueListenableBuilder<TextEditingValue>(
                                      valueListenable: myController1,
                                      builder: (context, _, __) {
                                        return ValueListenableBuilder<
                                            TextEditingValue>(
                                          valueListenable: myController2,
                                          builder: (context, _, __) {
                                            return ValueListenableBuilder<
                                                TextEditingValue>(
                                              valueListenable: myController3,
                                              builder: (context, _, __) {
                                                return ValueListenableBuilder<
                                                    TextEditingValue>(
                                                  valueListenable:
                                                      myController4,
                                                  builder: (context, _, __) {
                                                    return Text(
                                                      getTotalScore(),
                                                      style: const TextStyle(
                                                        fontSize: 28,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Colors.black,
                                                      ),
                                                    );
                                                  },
                                                );
                                              },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                )
                              ],
                            )),
                        Padding(
                          padding: const EdgeInsets.only(right: 12, top: 12),
                          child: Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              SmallContainer(text: "باستثناء"),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 12, top: 12),
                          child: MultiSelectRadio(
                            token: widget.token,
                            groupId: widget.groupId,
                            onSelectionChanged: (selectedMembers) {
                              print("الأعضاء المختارين: $selectedMembers");
                             
                              selectedStudentIds = selectedMembers;
                            },
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            bool allFieldsFilled =
                                myController1.text.isNotEmpty &&
                                    myController2.text.isNotEmpty &&
                                    myController3.text.isNotEmpty &&
                                    myController4.text.isNotEmpty &&
                                    getTotalScore() != "--";

                            if (isFirstClick && allFieldsFilled) {
                              setState(() {
                                isFirstClick = false;
                              });
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 2),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.primaryDarkBlue
                                          : AppColors.primaryLightBlue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Center(
                                      child: Text(
                                        isFirstClick ? "حفظ" : "تعديل",
                                        style: TextStyle(
                                          color: isDark
                                              ? AppColors.textLightBlack
                                              : AppColors.lightWithe,
                                          fontSize: 28,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            );
          }),
    );
  }
}

class BorderContainer extends StatelessWidget {
  Color borderColor;
  Color backgroundcolor;
  Color timeColor;
  String title;
  String time;
  BorderContainer({
    super.key,
    required this.backgroundcolor,
    required this.borderColor,
    required this.timeColor,
    required this.time,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: borderColor,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6),
          child: Column(
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 18, color: borderColor),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: backgroundcolor,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  time,
                  style: TextStyle(color: timeColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SmallContainer extends StatelessWidget {
  String text;

  SmallContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.navDarkGrey : AppColors.secondaryLightBlue,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
              fontSize: 20,
              color: isDark
                  ? AppColors.primaryDarkBlue
                  : AppColors.primaryLightBlue),
        ),
      ),
    );
  }
}

class SmallContainer2 extends StatelessWidget {
  String text;

  SmallContainer2({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color:
            isDark ? AppColors.primaryDarkBlue : AppColors.secondaryLightBlue,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
              fontSize: 18,
              color: isDark
                  ? AppColors.textLightBlack
                  : AppColors.primaryLightBlue),
        ),
      ),
    );
  }
}

class RowsContainer extends StatelessWidget {
  final String? pathImage;
  final String text;
  final String? infoGroup;
  final Color textColor;
  final String? groupMember;
  const RowsContainer({
    super.key,
    this.pathImage,
    this.groupMember,
    required this.text,
    required this.textColor,
    this.infoGroup,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: Row(
        textDirection: TextDirection.rtl,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (pathImage != null && pathImage!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: SvgPicture.asset(
                pathImage!,
                width: 24,
                height: 24,
              ),
            )
          else
            const SizedBox(width: 28),
          const SizedBox(width: 12),
          Expanded(
            child: IntrinsicWidth(
              child: Row(
                textDirection: TextDirection.rtl,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 120),
                    child: Text(
                      text,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 22,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  if (infoGroup != null && infoGroup!.isNotEmpty)
                    Expanded(
                      child: Text(
                        infoGroup!,
                        style: const TextStyle(
                          fontSize: 22,
                          color: AppColors.textLightGrey,
                        ),
                        textAlign: TextAlign.right,
                        overflow: TextOverflow.visible,
                      ),
                    )
                  else
                    Expanded(
                      child: AutoSizeText(
                        textDirection: TextDirection.rtl,
                        groupMember ?? "غير محدد",
                        style: const TextStyle(
                          fontSize: 22,
                          color: AppColors.textLightGrey,
                        ),
                        maxLines: 1,
                        minFontSize: 20,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
