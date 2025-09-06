import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/groups/details/group_details_model.dart';
import 'package:my_college/model/groups/details/group_member_model.dart';
import 'package:my_college/pages/groups/info_interviews_page.dart';
import 'package:my_college/services/form_operations_service.dart';
import 'package:my_college/services/groups/group_details_service.dart';
import 'package:my_college/widget/show_overlay_message.dart';

class FormRequestsPage extends StatelessWidget {
  final int groupId;
  final String token;
  const FormRequestsPage(
      {super.key, required this.groupId, required this.token});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: FutureBuilder<GroupDetailsModel>(
          future: GroupDetailsService().getFormRequestesDetails(token, groupId),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError ||
                !snapshot.hasData ||
                snapshot.data == null) {
              return const Center(child: Text("فشل في جلب البيانات"));
            }
            final groupDetails = snapshot.data!;
            int presentationGrade = groupDetails.groupGrade.presentationGrade;
            int projectGrade = groupDetails.groupGrade.projectGrade;
            int totalGrade = groupDetails.groupGrade.totalGrade;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 29),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.textLightBlack
                          : AppColors.lightWithe,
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
                            "طلبات الاستمارات",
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
                            padding: const EdgeInsets.only(right: 13, top: 10),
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
                                infoGroup:
                                    groupDetails.groupInformation.groupName,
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
                                infoGroup: groupDetails.groupInformation.leader,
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
                                infoGroup:
                                    groupDetails.groupInformation.membersCount,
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
                                groupMember: groupDetails
                                    .groupInformation.members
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
                              text: "استمارة 1",
                            ),
                          ],
                        ),
                      ),
                      if (groupDetails.form1 != null) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 16),
                          child: Row(
                            //crossAxisAlignment: CrossAxisAlignment.end,
                            textDirection: TextDirection.rtl,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 16),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: isDark
                                            ? AppColors.navDarkGrey
                                            : AppColors.buttonLightGrey,
                                      ),
                                    ),
                                    child: SvgPicture.asset(
                                        "lib/assets/images/photo-album-svgrepo-com.svg")),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      children: [
                                        Text(
                                          groupDetails.form1!.arabicTitle,
                                          style: TextStyle(
                                            fontSize: 18,
                                            color: isDark
                                                ? AppColors.textDarkTheme
                                                : AppColors.textLightBlack,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          textDirection: TextDirection.rtl,
                                          children: [
                                            SvgPicture.asset(
                                                "lib/assets/images/calendar-days.svg"),
                                            const SizedBox(width: 4),
                                            const Text(
                                              ": تاريخ انشاء الاستمارة",
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.grey),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              groupDetails.form1!.creationDate,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: isDark
                                                    ? AppColors.primaryDarkBlue
                                                    : AppColors
                                                        .primaryLightBlue,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        GestureDetector(
                                          onTap: () async {
                                            try {
                                              final result =
                                                  await FormOperationsService()
                                                      .rejectForm(
                                                          token!, groupId);

                                              if (result.statusCode == 200) {
                                                showOverlayMessage(
                                                    context,
                                                    result.title,
                                                    result.body,
                                                    AlertType.success);
                                              } else {
                                                showOverlayMessage(
                                                    context,
                                                    result.title,
                                                    result.body,
                                                    AlertType.error);
                                              }
                                            } catch (e) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                    content: Text(
                                                        "فشل رفض الاستمارة: $e")),
                                              );
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: AppColors.yellowLight,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              textDirection: TextDirection.rtl,
                                              children: [
                                                Icon(Icons.close,
                                                    color: isDark
                                                        ? AppColors
                                                            .backGroundDark
                                                        : AppColors.lightWithe,
                                                    size: 14),
                                                const SizedBox(width: 4),
                                                Text(
                                                  'رفض الاستمارة',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: isDark
                                                        ? AppColors
                                                            .backGroundDark
                                                        : AppColors.lightWithe,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        GestureDetector(
                                          onTap: () async {
                                            try {
                                              final result =
                                                  await FormOperationsService()
                                                      .approvedForm(
                                                          token!, groupId);

                                              if (result.statusCode == 200) {
                                                showOverlayMessage(
                                                    context,
                                                    result.title,
                                                    result.body,
                                                    AlertType.success);
                                              } else {
                                                showOverlayMessage(
                                                    context,
                                                    result.title,
                                                    result.body,
                                                    AlertType.error);
                                              }
                                            } catch (e) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                    content: Text(
                                                        "فشل توقيع الاستمارة: $e")),
                                              );
                                            }
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: AppColors
                                                  .borderContainerGreenL,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              textDirection: TextDirection.rtl,
                                              children: [
                                                Icon(Icons.check,
                                                    color: isDark
                                                        ? AppColors
                                                            .backGroundDark
                                                        : AppColors.lightWithe,
                                                    size: 14),
                                                const SizedBox(width: 4),
                                                Text(
                                                  'توقيع',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: isDark
                                                        ? AppColors
                                                            .backGroundDark
                                                        : AppColors.lightWithe,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? AppColors.primaryDarkGrey
                                                : AppColors.buttonLightGrey,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Row(
                                            textDirection: TextDirection.rtl,
                                            children: [
                                              SvgPicture.asset(
                                                  "lib/assets/images/download-minimalistic-svgrepo-com.svg"),
                                              const SizedBox(width: 6),
                                              const Text(
                                                "تنزيل",
                                                style: TextStyle(
                                                    fontSize: 11,
                                                    color: AppColors
                                                        .notSelectedFilter),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // Container(
                                        //   padding: const EdgeInsets.symmetric(
                                        //       horizontal: 12, vertical: 2),
                                        //   decoration: BoxDecoration(
                                        //     color: isDark
                                        //         ? AppColors.primaryDarkBlue
                                        //         : AppColors.borderContainerBlueL,
                                        //     borderRadius:
                                        //         BorderRadius.circular(12),
                                        //   ),
                                        //   child: Row(
                                        //     textDirection: TextDirection.rtl,
                                        //     children: [
                                        //       Icon(Icons.remove_red_eye,
                                        //           color: isDark
                                        //               ? AppColors.backGroundDark
                                        //               : AppColors.lightWithe,
                                        //           size: 14),
                                        //       const SizedBox(width: 4),
                                        //       Text(
                                        //         'معاينة',
                                        //         style: TextStyle(
                                        //           fontSize: 11,
                                        //           color: isDark
                                        //               ? AppColors.backGroundDark
                                        //               : AppColors.lightWithe,
                                        //         ),
                                        //       ),
                                        //     ],
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ] else ...[
                        const Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            textDirection: TextDirection.rtl,
                            children: [
                              Expanded(
                                  child: Text(
                                textAlign: TextAlign.right,
                                "لايوجد معلومات عن الاستمارة 1 خاصة بالمجموعة لعدم التقدم اليها بعد ، يمكن لمشرف المجموعة طلب هذه الاستمارة عند بدء وقتها",
                                style: TextStyle(
                                  color: AppColors.notSelectedFilter,
                                ),
                              ))
                            ],
                          ),
                        ),
                      ],

                      // Padding(
                      //   padding: const EdgeInsets.only(right: 12, top: 12),
                      //   child: Row(
                      //     textDirection: TextDirection.rtl,
                      //     children: [
                      //       SmallContainer(
                      //         text: "استمارة 2",
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // const Padding(
                      //   padding:
                      //       EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.end,
                      //     crossAxisAlignment: CrossAxisAlignment.end,
                      //     textDirection: TextDirection.rtl,
                      //     children: [
                      //       Expanded(
                      //           child: Text(
                      //         textAlign: TextAlign.right,
                      //         "لايوجد معلومات عن الاستمارة 2 خاصة بالمجموعة لعدم التقدم اليها بعد ، يمكن لمشرف المجموعة طلب هذه الاستمارة عند بدء وقتها",
                      //         style: TextStyle(
                      //           color: AppColors.notSelectedFilter,
                      //         ),
                      //       ))
                      //     ],
                      //   ),
                      // ),
                      Divider(
                        indent: 50.0,
                        endIndent: 50.0,
                        thickness: 1,
                        color: isDark
                            ? AppColors.primaryDarkGrey
                            : Colors.grey[200],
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 16),
                        child: Container(
                          //padding: EdgeInsets.symmetric(horizontal: 60, vertical: 60),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.navDarkGrey
                                  : AppColors.buttonLightGrey,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: isDark
                                                  ? AppColors
                                                      .borderContainerBlueD
                                                  : AppColors
                                                      .borderContainerBlueL,
                                              width: 2,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 4),
                                            child: Column(
                                              children: [
                                                Text(
                                                  ": تاريخ المقابلة",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    color: isDark
                                                        ? AppColors
                                                            .borderContainerBlueD
                                                        : AppColors
                                                            .borderContainerBlueL,
                                                  ),
                                                ),
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 12),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors
                                                            .primaryDarkGrey
                                                        : AppColors
                                                            .lightWitheGrey,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                  ),
                                                  child: Text(
                                                    groupDetails
                                                        .interviewInformation
                                                        .date,
                                                    style: TextStyle(
                                                        color: isDark
                                                            ? AppColors
                                                                .textDarkTheme
                                                            : AppColors
                                                                .textLightGrey),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                          color: isDark
                                              ? AppColors.borderContainerGreenD
                                              : AppColors.borderContainerGreenL,
                                          width: 2,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 4),
                                        child: Column(
                                          children: [
                                            Text(
                                              ": يوم المقابلة",
                                              style: TextStyle(
                                                fontSize: 18,
                                                color: isDark
                                                    ? AppColors
                                                        .borderContainerGreenD
                                                    : AppColors
                                                        .borderContainerGreenL,
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12),
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? AppColors.primaryDarkGrey
                                                    : AppColors.lightWitheGrey,
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              child: Text(
                                                groupDetails
                                                    .interviewInformation.day,
                                                style: TextStyle(
                                                  color: isDark
                                                      ? AppColors.textDarkTheme
                                                      : AppColors.textLightGrey,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 12, right: 8),
                                                child: Container(
                                                  // padding: const EdgeInsets.symmetric(
                                                  //     horizontal: 12, vertical: 12),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors
                                                            .primaryDarkBlue
                                                        : AppColors
                                                            .secondaryLightBlue,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                        "التقيم المرحلي",
                                                        style: TextStyle(
                                                            fontSize: 12,
                                                            color: isDark
                                                                ? AppColors
                                                                    .textLightBlack
                                                                : AppColors
                                                                    .primaryLightBlue)),
                                                  ),
                                                ),
                                              ),
                                              // SizedBox(height: 2),

                                              Text(
                                                  groupDetails.groupGrade !=
                                                              null &&
                                                          groupDetails
                                                                  .groupGrade
                                                                  .presentationGrade !=
                                                              null
                                                      ? "${groupDetails.groupGrade.presentationGrade}"
                                                      : "--",
                                                  style: TextStyle(
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: isDark
                                                          ? AppColors
                                                              .textDarkTheme
                                                          : AppColors
                                                              .backGroundDark)),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 12, right: 8),
                                                child: Container(
                                                  // padding: const EdgeInsets.symmetric(
                                                  //     horizontal: 12),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors
                                                            .primaryDarkBlue
                                                        : AppColors
                                                            .secondaryLightBlue,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      "التقيم النهائي",
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          color: isDark
                                                              ? AppColors
                                                                  .textLightBlack
                                                              : AppColors
                                                                  .primaryLightBlue),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                  groupDetails.groupGrade !=
                                                              null &&
                                                          groupDetails
                                                                  .groupGrade
                                                                  .projectGrade !=
                                                              null
                                                      ? "${groupDetails.groupGrade.projectGrade}"
                                                      : "--",
                                                  style: TextStyle(
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: isDark
                                                          ? AppColors
                                                              .textDarkTheme
                                                          : AppColors
                                                              .backGroundDark)),
                                            ],
                                          ),
                                        ),
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 12, right: 8),
                                                child: Container(
                                                  // padding: const EdgeInsets.symmetric(
                                                  //     horizontal: 12),
                                                  decoration: BoxDecoration(
                                                    color: isDark
                                                        ? AppColors
                                                            .primaryDarkBlue
                                                        : AppColors
                                                            .secondaryLightBlue,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      "العلامة",
                                                      style: TextStyle(
                                                          fontSize: 12,
                                                          color: isDark
                                                              ? AppColors
                                                                  .textLightBlack
                                                              : AppColors
                                                                  .primaryLightBlue),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                  groupDetails.groupGrade !=
                                                              null &&
                                                          groupDetails
                                                                  .groupGrade
                                                                  .totalGrade !=
                                                              null
                                                      ? "${groupDetails.groupGrade.totalGrade}"
                                                      : "--",
                                                  style: TextStyle(
                                                      fontSize: 24,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: isDark
                                                          ? AppColors
                                                              .textDarkTheme
                                                          : AppColors
                                                              .backGroundDark)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 12),
                                      child: AutoSizeText(
                                        textAlign: TextAlign.right,
                                        textDirection: TextDirection.rtl,
                                        groupDetails.groupGrade.memberWithGrade
                                            .map((m) => m.name)
                                            .join("، "),
                                        style: TextStyle(
                                            fontSize: 24,
                                            color: AppColors.textLightGrey),
                                        maxLines: 1,
                                        minFontSize: 18,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ))
              ],
            );
          }),
    );
  }
}
