import 'package:auto_size_text/auto_size_text.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/main.dart';
import 'package:my_college/model/groups/filter/finalInterviews_model.dart';
import 'package:my_college/model/groups/filter/groups_model.dart';
import 'package:my_college/pages/groups/form_requests_page.dart';
import 'package:my_college/pages/groups/info_interviews_page.dart';
import 'package:my_college/services/groups/group_details_service.dart';
import 'package:my_college/services/groups/groups_filter_service.dart';

class GroupsPage extends StatefulWidget {
  const GroupsPage({super.key});

  @override
  State<GroupsPage> createState() => _GroupsPageState();
}

enum GroupsFilter {
  finalInterviews,
  formRequests,
  all,
}
CancelToken cancelToken = CancelToken();

extension GroupsFilterAction on GroupsFilter {
  void onTapAction(State state) {
    final currentState = state as _GroupsPageState;
    currentState.setState(() {
      currentState.selectedFilter = this;
    });
  }
}

extension GroupsFilterExtension on GroupsFilter {
  String get label {
    switch (this) {
      case GroupsFilter.finalInterviews:
        return "مقابلات نهائية";
      case GroupsFilter.formRequests:
        return "طلبات الاستمارات";
      case GroupsFilter.all:
        return "الكل";
    }
  }
}

final token = prefs.getString('token') ?? '';

class _GroupsPageState extends State<GroupsPage> {
  // String selectedFilter = "الكل";
  // final filters = ["مقابلات نهائية", "طلبات الاستمارات", "الكل"];
  GroupsFilter selectedFilter = GroupsFilter.all;

  final List<GroupsFilter> filters = GroupsFilter.values;
  final TextEditingController _searchController = TextEditingController();
  List<FinalinterviewsModel> _searchResults = [];
  bool _isSearching = false;
@override
void dispose() {
  cancelToken.cancel("تم إلغاء الطلب بسبب إغلاق الصفحة");
  super.dispose();
}
  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputTheme = Theme.of(context).inputDecorationTheme;

    Widget buildFilteredContent() {
      switch (selectedFilter) {
        case GroupsFilter.finalInterviews:
          return Expanded(
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _isSearching = false;
                            _searchResults.clear();
                          });
                        },
                        child: Text(
                          "إلغاء",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? AppColors.cancelInGroupPageD
                                : AppColors.cancelInGroupPageL,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontSize: 14),
                          controller: _searchController,
                          textAlign: TextAlign.right,
                          decoration: InputDecoration(
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(8),
                              child: SvgPicture.asset(
                                'lib/assets/images/zoom.svg',
                                fit: BoxFit.fill,
                              ),
                            ),
                            hintText: "البحث عن محادثات",
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            isDense: true,
                            hintStyle: inputTheme.hintStyle,
                            filled: inputTheme.filled,
                            fillColor: inputTheme.fillColor,
                            border: inputTheme.border,
                          ),
                          onChanged: (value) async {
                            if (value.isEmpty) {
                              setState(() {
                                _isSearching = false;
                                _searchResults.clear();
                              });
                            } else {
                              setState(() {
                                _isSearching = true;
                              });
                              try {
                                final results = await GroupsService()
                                    .searchGroups(token, value);
                                setState(() {
                                  _searchResults = results;
                                });
                              } catch (e) {
                                setState(() {
                                  _searchResults = [];
                                });
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                FutureBuilder<List<FinalinterviewsModel>>(
                    future: _isSearching
                        ? Future.value(_searchResults)
                        : GroupsService().getFinalinterviews(token),
                    builder: (context, snapshot) {
                      if (_isSearching) {
                        if (_searchResults.isEmpty) {
                          return const Center(
                              child: Text("لا يوجد نتائج بهذا الاسم"));
                        }
                        return Expanded(
                            child: _buildList(context, _searchResults));
                      }

                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text("خطأ: ${snapshot.error}"));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text("لا يوجد غروبات"));
                      } else {
                        return Expanded(
                            child: _buildList(
                                context, snapshot.data!));
                      }
                    }),
              ],
            ),
          );

        case GroupsFilter.formRequests:
          return FutureBuilder<List<GroupsModel>>(
              future: GroupsService().getAllFormRequests(token),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("خطأ: ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("لا يوجد غروبات"));
                } else {
                  final groups = snapshot.data!;
                  return Expanded(
                      child: ListView.separated(
                          itemCount: groups.length,
                          //itemCount: 6,
                          separatorBuilder: (context, index) => const Divider(
                                color: Color.fromRGBO(158, 158, 158, 1),
                                thickness: 0.2,
                                indent: 12,
                                endIndent: 12,
                              ),
                          itemBuilder: (context, index) {
                            final group = groups[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: Container(
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    textDirection: TextDirection.rtl,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 12),
                                        child: Container(
                                          width: 58,
                                          height: 58,
                                          decoration: BoxDecoration(
                                              color: Colors.grey.shade300,
                                              borderRadius:
                                                  BorderRadius.circular(18)
                                              // shape: BoxShape.circle,
                                              ),
                                          child: isDark
                                              ? Image.asset(
                                                  "lib/assets/images/dark/night.png")
                                              : Image.asset(
                                                  "lib/assets/images/light/light.png"),
                                        ),
                                      ),
                                      //  const SizedBox(width: 12),

                                      Expanded(
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(right: 12),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              Text(group.name,
                                                  textAlign: TextAlign.right,
                                                 
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 20,
                                                    color: isDark
                                                        ? AppColors
                                                            .textDarkTheme
                                                        : AppColors
                                                            .textLightBlack,
                                                  )),
                                              const SizedBox(height: 6),
                                              Row(
                                                textDirection:
                                                    TextDirection.rtl,
                                                children: [
                                                  Wrap(
                                                    spacing: 6,
                                                    runSpacing: 4,
                                                    children: [
                                                      if (group.form1 != null)
                                                        _Tag(
                                                            label:
                                                                "${group.form1?.replaceAll(RegExp(r'[^ء-ي\s]'), '') ?? ''} + ${group.form1?.replaceAll(RegExp(r'[ء-ي]+|#'), '') ?? ''}"),
                                                      if (group.form2 != null)
                                                        _Tag(
                                                            label:
                                                                "${group.form2?.replaceAll(RegExp(r'[^ء-ي\s]'), '') ?? ''} + ${group.form1?.replaceAll(RegExp(r'[ء-ي]+|#'), '') ?? ''}"),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      // const SizedBox(width: 12),
                                      // عدد الأشخاص
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                isDark
                                                    ? 'lib/assets/images/dark/users-filled (1).svg'
                                                    : "lib/assets/images/light/users-filled.svg",
                                                fit: BoxFit.fill,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(group.numberOfMembers,
                                                  //"513",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 24,
                                                      color: isDark
                                                          ? AppColors
                                                              .textDarkTheme
                                                          : AppColors
                                                              .textLightBlack)),
                                            ],
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        FormRequestsPage(
                                                          groupId: group.id,
                                                          token: token,
                                                        )),
                                              );
                                            },
                                            child: const _Tag(
                                                label: "معاينة المجموعة",
                                                isBlue: true),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }));
                }
              });

        case GroupsFilter.all:
        default:
          return FutureBuilder<List<GroupsModel>>(
              future: GroupsService().getAllGroupsInfo(token).then((value) {
                print("وصلنا للـ FutureBuilder: ${value.length} غروبات");
                return value;
              }),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("خطأ: ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("لا يوجد غروبات"));
                } else {
                  final groups = snapshot.data!;
                  return Expanded(
                    child: ListView.separated(
                        itemCount: groups.length,
                        separatorBuilder: (context, index) => const Divider(
                              color: Color.fromRGBO(158, 158, 158, 1),
                              thickness: 0.2,
                              indent: 12,
                              endIndent: 12,
                            ),
                        itemBuilder: (context, index) {
                          final group = groups[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 5),
                            child: Container(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  textDirection: TextDirection.rtl,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Container(
                                        width: 58,
                                        height: 58,
                                        decoration: BoxDecoration(
                                            color: Colors.grey.shade300,
                                            borderRadius:
                                                BorderRadius.circular(18)
                                            // shape: BoxShape.circle,
                                            ),
                                        child:
                                            // Image.network(
                                            //       group.groupImage,
                                            //       width: 60,
                                            //       height: 60,
                                            //       fit: BoxFit.cover,
                                            //       errorBuilder: (context, error,
                                            //               stackTrace) =>
                                            //           const Icon(Icons
                                            //               .image_not_supported),
                                            //     ),
                                            isDark
                                                ? Image.asset(
                                                    "lib/assets/images/dark/night.png")
                                                : Image.asset(
                                                    "lib/assets/images/light/light.png"),
                                      ),
                                    ),
                                    //  const SizedBox(width: 12),

                                    Expanded(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(right: 12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            AutoSizeText(
                                                maxLines: 1,
                                                // minFontSize: 20,
                                                overflow: TextOverflow.ellipsis,
                                                group.name,
                                                textAlign: TextAlign.right,
                                                //"غروب نمو البرمجيات",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20,
                                                  color: isDark
                                                      ? AppColors.textDarkTheme
                                                      : AppColors
                                                          .textLightBlack,
                                                )),
                                            // Text(
                                            //   group.name,
                                            //     textAlign: TextAlign.right,
                                            //     //"غروب نمو البرمجيات",
                                            //     style: TextStyle(
                                            //       fontWeight: FontWeight.bold,
                                            //       fontSize: 20,
                                            //       color: isDark
                                            //           ? AppColors.textDarkTheme
                                            //           : AppColors
                                            //               .textLightBlack,
                                            //     )),
                                            const SizedBox(height: 6),
                                            Row(
                                              textDirection: TextDirection.rtl,
                                              children: [
                                                Wrap(
                                                  spacing: 6,
                                                  runSpacing: 4,
                                                  children: [
                                                    if (group.form1 != null)
                                                      _Tag(
                                                          label:
                                                              "${group.form1?.replaceAll(RegExp(r'[^ء-ي\s]'), '') ?? ''} + ${group.form1?.replaceAll(RegExp(r'[ء-ي]+|#'), '') ?? ''}"),
                                                    if (group.form2 != null)
                                                      _Tag(
                                                          label:
                                                              "${group.form2?.replaceAll(RegExp(r'[^ء-ي\s]'), '') ?? ''} + ${group.form1?.replaceAll(RegExp(r'[ء-ي]+|#'), '') ?? ''}"),
                                                    if (group.form1 == null &&
                                                        group.form2 == null)
                                                      const _Tag(
                                                          label:
                                                              "هذا الغروب لم يقوم بتقديم اي استمارة"),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    // const SizedBox(width: 12),
                                    // عدد الأشخاص
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              isDark
                                                  ? 'lib/assets/images/dark/users-filled (1).svg'
                                                  : "lib/assets/images/light/users-filled.svg",
                                              fit: BoxFit.fill,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(group.numberOfMembers,
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 24,
                                                    color: isDark
                                                        ? AppColors
                                                            .textDarkTheme
                                                        : AppColors
                                                            .textLightBlack)),
                                          ],
                                        ),
                                        InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      FormRequestsPage(
                                                        groupId: group.id,
                                                        token: token,
                                                      )),
                                            );
                                          },
                                          child: const _Tag(
                                              label: "معاينة المجموعة",
                                              isBlue: true),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                  );
                }
              });
      }
    }

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
              color: isDark ? AppColors.textLightBlack : AppColors.lightWithe,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "غروبات",
                      style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.textDarkTheme
                              : AppColors.textLightBlack),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    textDirection: TextDirection.rtl,
                    children: filters.reversed.map((filter) {
                      final isSelected = selectedFilter == filter;
                      return GestureDetector(
                        onTap: () => filter.onTapAction(this),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 3),
                          decoration: BoxDecoration(
                            color: isDark
                                ? isSelected
                                    ? AppColors.primaryDarkBlue
                                    : AppColors.primaryDarkGrey
                                : isSelected
                                    ? const Color(0xffE2F4FC)
                                    : const Color(0xffF1F1F1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              filter.label,
                              style: TextStyle(
                                  fontSize: 17,
                                  color: isSelected
                                      ? isDark
                                          ? AppColors.backSvgDark
                                          : AppColors.primaryLightBlue
                                      : isDark
                                          ? AppColors.notSelectedFilter
                                          : AppColors.lightfield),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          buildFilteredContent(),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  final bool isBlue;
  const _Tag({required this.label, this.isBlue = false});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: isBlue
          ? const EdgeInsets.symmetric(horizontal: 8, vertical: 4)
          : const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: isBlue
            ? isDark
                ? AppColors.primaryDarkBlue
                : AppColors.primaryLightBlue
            : isDark
                ? AppColors.primaryDarkGrey
                : AppColors.secondaryLightBlue,
        borderRadius:
            isBlue ? BorderRadius.circular(12) : BorderRadius.circular(5),
      ),
      child: isBlue
          ? Row(
              textDirection: TextDirection.rtl,
              children: [
                Image.asset(
                  isDark
                      ? "lib/assets/images/dark/eye.png"
                      : "lib/assets/images/light/eye.png",
                  width: 10,
                  height: 10,
                  fit: BoxFit.fill,
                ),
                SizedBox(
                  width: 3,
                ),
                AutoSizeText(
                  label,
                  style: TextStyle(
                      color: isBlue
                          ? isDark
                              ? AppColors.backSvgDark
                              : AppColors.lightWithe
                          : isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue,
                      fontSize: 12,
                      fontWeight: !isBlue ? FontWeight.bold : FontWeight.w400),
                ),
              ],
            )
          : Row(
              textDirection: TextDirection.ltr,
              children: [
                AutoSizeText(
                  //textAlign: TextAlign.right,
                  "$label ",
                  style: TextStyle(
                      color: isBlue
                          ? isDark
                              ? AppColors.backSvgDark
                              : AppColors.lightWithe
                          : isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue,
                      fontSize: 12,
                      fontWeight: !isBlue ? FontWeight.bold : FontWeight.w400),
                ),
              ],
            ),
    );
  }
}

Widget _buildList(BuildContext context, List<FinalinterviewsModel> groups) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return ListView.separated(
      itemCount: groups.length,
      // itemCount: 8,
      separatorBuilder: (context, index) => const Divider(
            color: Color.fromRGBO(158, 158, 158, 1),
            thickness: 0.2,
            indent: 12,
            endIndent: 12,
          ),
      itemBuilder: (context, index) {
        final group = groups[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Container(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(18)),
                      child:

                          //  Image.network(
                          //   group.groupImage,
                          //   width: 60,
                          //   height: 60,
                          //   fit: BoxFit.cover,
                          //   errorBuilder: (context, error,
                          //           stackTrace) =>
                          //       const Icon(Icons
                          //           .image_not_supported),
                          // ),

                          isDark
                              ? Image.asset("lib/assets/images/dark/night.png")
                              : Image.asset(
                                  "lib/assets/images/light/light.png"),
                    ),
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                              //"غروب نمور البرمجيات",
                              textAlign: TextAlign.right,
                              group.name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack,
                              )),
                          const SizedBox(height: 6),
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Wrap(
                                spacing: 6,
                                runSpacing: 4,
                                children: [
                                  // _Tag(label: "استبعاد#"),
                                  // _Tag(label: "مقابلة 2#"),
                                  if (group.form1 != null)
                                    _Tag(
                                        label:
                                            "${group.form1?.replaceAll(RegExp(r'[^ء-ي\s]'), '') ?? ''} + ${group.form1?.replaceAll(RegExp(r'[ء-ي]+|#'), '') ?? ''}"),
                                  if (group.form2 != null)
                                    _Tag(
                                        label:
                                            "${group.form2?.replaceAll(RegExp(r'[^ء-ي\s]'), '') ?? ''} + ${group.form1?.replaceAll(RegExp(r'[ء-ي]+|#'), '') ?? ''}"),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // const SizedBox(width: 12),

                  Column(
                    children: [
                      Row(
                        children: [
                          if (group.totalGrade != null) ...[
                            SvgPicture.asset(
                              "lib/assets/images/check-double.svg",
                              // isDark
                              //     ? 'lib/assets/images/dark/users-filled (1).svg'
                              //     : "lib/assets/images/light/users-filled.svg",
                              fit: BoxFit.fill,
                            ),
                            const SizedBox(width: 4),
                            Text(group.totalGrade!,
                                // group.numberOfMembers,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.textLightBlack)),
                          ] else ...[
                            SvgPicture.asset(
                              //"lib/assets/images/check-double.svg",
                              isDark
                                  ? 'lib/assets/images/dark/users-filled (1).svg'
                                  : "lib/assets/images/light/users-filled.svg",
                              fit: BoxFit.fill,
                            ),
                            const SizedBox(width: 4),
                            Text(group.interviewTime,
                                // group.numberOfMembers,
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.textLightBlack)),
                          ]
                        ],
                      ),
                      if (group.totalGrade != null) ...[
                        InkWell(
                            onTap: () async {
                              final groupId = group.id;
                              final details = await GroupDetailsService()
                                  .getFinalInterviewDetails(token, groupId);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => InfoInterviewsPage(
                                          groupId: group.id,
                                          token: token,
                                        )),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 13, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.yellowLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                textDirection: TextDirection.rtl,
                                children: [
                                  SvgPicture.asset(
                                    isDark
                                        ? "lib/assets/images/dark/circle-compose-2 (2).svg"
                                        : "lib/assets/images/light/circle-compose-2.svg",
                                    fit: BoxFit.fill,
                                  ),
                                  SizedBox(
                                    width: 3,
                                  ),
                                  AutoSizeText(
                                    "تعديل العلامة",
                                    style: TextStyle(
                                        color: isDark
                                            ? AppColors.backSvgDark
                                            : AppColors.lightWithe,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                            )),
                      ] else ...[
                        InkWell(
                          onTap: () async {
                            final groupId = group.id;
                            final details = await GroupDetailsService()
                                .getFinalInterviewDetails(token, groupId);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => InfoInterviewsPage(
                                        groupId: group.id,
                                        token: token,
                                      )),
                            );
                          },
                          child: const _Tag(
                              label: "معاينة المجموعة", isBlue: true),
                        ),
                      ]
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      });

}
