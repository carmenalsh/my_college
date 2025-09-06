import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/main.dart';
import 'package:my_college/model/announcement/announcement_list_model.dart';
import 'package:my_college/model/favorits/favorits_model.dart';
import 'package:my_college/services/announcement_service.dart';
import 'package:my_college/services/favorits_service.dart';
import 'package:my_college/widget/show_overlay_message.dart';
import 'package:open_filex/open_filex.dart';

class PhotoAnnouncementPage extends StatefulWidget {
  const PhotoAnnouncementPage({super.key});

  @override
  State<PhotoAnnouncementPage> createState() => _PhotoAnnouncementPageState();
}

enum AnnouncementFilter {
  favorite,
  administrative,
  all,
}

extension AnnouncementFilterAction on AnnouncementFilter {
  void onTapAction(State state) {
    final currentState = state as _PhotoAnnouncementPageState;
    currentState.setState(() {
      currentState.selectedFilter = this;
    });
  }
}

extension GroupsFilterExtension on AnnouncementFilter {
  String get label {
    switch (this) {
      case AnnouncementFilter.favorite:
        return "المفضلة";
      case AnnouncementFilter.administrative:
        return "اداري";
      case AnnouncementFilter.all:
        return "الكل";
    }
  }
}

final token = prefs.getString('token') ?? '';

class _PhotoAnnouncementPageState extends State<PhotoAnnouncementPage> {
  AnnouncementFilter selectedFilter = AnnouncementFilter.all;
  String? selectedUser;
  final List<AnnouncementFilter> filters = AnnouncementFilter.values;
  int selectedIndex = 2;
  late PageController _pageController;
  late final ValueNotifier<int> selectedIndexNotifier;
  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      viewportFraction: 0.65,
      initialPage: 2,
    );

    selectedIndexNotifier = ValueNotifier<int>(0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    selectedIndexNotifier.dispose();
    super.dispose();
  }

  @override
  bool isFavorite = true;
  Future<void> _toggleFavorite(int itemId) async {
    if (isFavorite) {
      try {
        final result =
            await FavoritsService().removeFromFavorites(token, itemId);

        if (result.statusCode == 201) {
          setState(() {
            isFavorite = false;
          });
          showOverlayMessage(
              context, result.title, result.body, AlertType.success);
        } else {
          showOverlayMessage(
              context, result.title, result.body, AlertType.error);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("فشل الحذف: $e")),
        );
      }
    } else {
      try {
        final result = await FavoritsService().AddFromFavorites(token, itemId);

        if (result.statusCode == 201) {
          setState(() {
            isFavorite = true;
          });
          showOverlayMessage(
              context, result.title, result.body, AlertType.success);
        } else {
          showOverlayMessage(
              context, result.title, result.body, AlertType.error);
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("فشل الإضافة: $e")),
        );
      }
    }
  }

  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final PageController _pageController = PageController(
      viewportFraction: 0.65,
      initialPage: 0,
    );
    Widget AnnouncementsFilteredContent() {
      switch (selectedFilter) {
        case AnnouncementFilter.all:
          return FutureBuilder<AnnouncementListModel>(
              future: AnnouncementService().getDoctorFileAnnouncements(token),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError ||
                    !snapshot.hasData ||
                    snapshot.data == null) {
                  return const Center(child: Text("فشل في جلب البيانات"));
                }
                final allImage = snapshot.data!;
                final int count = allImage.count;

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      textDirection: TextDirection.rtl,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 14, bottom: 14),
                          child: Text(
                            "الأحدث",
                            style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack),
                          ),
                        ),
                        ValueListenableBuilder<int>(
                            valueListenable: selectedIndexNotifier,
                            builder: (context, selectedIndex, _) {
                              return Row(
                                children: List.generate(4, (index) {
                                  final isSelected = index == selectedIndex;
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 4),
                                    width: isSelected ? 14 : 6,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? isDark
                                              ? AppColors.primaryDarkBlue
                                              : AppColors.primaryLightBlue
                                          : isDark
                                              ? AppColors.navDarkGrey
                                              : AppColors.buttonLightGrey,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  );
                                }),
                              );
                            }),
                      ],
                    ),
                    Container(
                      height: 140,
                      child: SizedBox(
                        height: 90,
                        child: PageView.builder(
                            controller: _pageController,
                            itemCount: 4,
                            reverse: true,
                            padEnds: false,
                            onPageChanged: (index) {
                              selectedIndexNotifier.value =
                                  allImage.latestAnnouncements.length -
                                      1 -
                                      index;
                            },
                            itemBuilder: (context, index) {
                              final announcement =
                                  allImage.latestAnnouncements[index];
                              return Padding(
                                padding: const EdgeInsets.only(
                                  top: 12,
                                  bottom: 12,
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: SizedBox(
                                    height: 140,
                                    child: ValueListenableBuilder<int>(
                                        valueListenable: selectedIndexNotifier,
                                        builder: (context, selectedIndex, _) {
                                          return AnimatedContainer(
                                            key:
                                                PageStorageKey(announcement.id),
                                            width: 380,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 6),
                                            duration: const Duration(
                                                milliseconds: 300),
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            decoration: BoxDecoration(
                                                color: isDark
                                                    ? AppColors.primaryDarkGrey
                                                    : AppColors.lightWitheGrey,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: isDark
                                                      ? AppColors
                                                          .borderContainer
                                                      : AppColors.lightfield,
                                                  width: 1,
                                                )),
                                            child: Row(
                                              textDirection: TextDirection.rtl,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 14),
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6,
                                                        vertical: 12),
                                                    decoration: BoxDecoration(
                                                      color: isDark
                                                          ? AppColors
                                                              .navDarkGrey
                                                          : AppColors
                                                              .primaryLightBlue,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    child: SvgPicture.asset(
                                                        "lib/assets/images/photo-album-svgrepo-com.svg"),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(right: 8),
                                                        child: AutoSizeText(
                                                          textAlign:
                                                              TextAlign.right,
                                                          allImage
                                                              .latestAnnouncements
                                                              .first
                                                              .title,
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: isDark
                                                                  ? AppColors
                                                                      .textDarkTheme
                                                                  : AppColors
                                                                      .textLightBlack),
                                                          maxLines: 2,
                                                          minFontSize: 14,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 2,
                                                      ),
                                                      Row(
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    right: 8),
                                                            child: SvgPicture.asset(
                                                                "lib/assets/images/calendar-days.svg"),
                                                          ),
                                                          const SizedBox(
                                                            width: 4,
                                                          ),
                                                          const Text(
                                                            ": تاريخ النشر",
                                                            style: TextStyle(
                                                                color: AppColors
                                                                    .lightfield,
                                                                fontSize: 12),
                                                          ),
                                                          const SizedBox(
                                                            width: 4,
                                                          ),
                                                          Text(
                                                            allImage
                                                                .latestAnnouncements
                                                                .first
                                                                .createdAt,
                                                            style: TextStyle(
                                                                color: isDark
                                                                    ? AppColors
                                                                        .primaryDarkBlue
                                                                    : AppColors
                                                                        .primaryLightBlue),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 4,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async {
                                                              try {
                                                                final image = await AnnouncementService()
                                                                    .downloadAnnouncement(
                                                                        token,
                                                                        allImage
                                                                            .latestAnnouncements
                                                                            .first
                                                                            .id);
                                                                await OpenFilex
                                                                    .open(image
                                                                        .path);
                                                                showOverlayMessage(
                                                                    context,
                                                                    "تم تحميل الصورة بنجاح",
                                                                    "يمكنك الآن روؤية الإعلان",
                                                                    AlertType
                                                                        .success);
                                                              } catch (e) {
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(
                                                                  SnackBar(
                                                                      content: Text(
                                                                          "خطأ أثناء تحميل الملف: $e")),
                                                                );
                                                              }
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          2),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: isDark
                                                                    ? AppColors
                                                                        .navDarkGrey
                                                                    : AppColors
                                                                        .buttonLightGrey,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                              child: Row(
                                                                  textDirection:
                                                                      TextDirection
                                                                          .rtl,
                                                                  children: [
                                                                    SvgPicture
                                                                        .asset(
                                                                            "lib/assets/images/download-minimalistic-svgrepo-com.svg"),
                                                                    const SizedBox(
                                                                        width:
                                                                            6),
                                                                    const Text(
                                                                      "تنزيل",
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              11,
                                                                          color:
                                                                              AppColors.notSelectedFilter),
                                                                    ),
                                                                  ]),
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 8,
                                                          ),
                                                          Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(1),
                                                            decoration:
                                                                BoxDecoration(
                                                                    color: isDark
                                                                        ? AppColors
                                                                            .navDarkGrey
                                                                        : AppColors
                                                                            .lightWithe,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            25),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: isDark
                                                                          ? AppColors
                                                                              .cancelInGroupPageD
                                                                          : AppColors
                                                                              .borderheartContainer,
                                                                      width: 1,
                                                                    )),
                                                            child: Icon(
                                                              Icons
                                                                  .favorite_border_outlined,
                                                              size: 20,
                                                              color: isDark
                                                                  ? AppColors
                                                                      .cancelInGroupPageD
                                                                  : AppColors
                                                                      .borderheartContainer,
                                                            ),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        }),
                                  ),
                                ),
                              );
                            }),
                      ),
                    ),
                    Divider(
                      indent: 40.0,
                      endIndent: 40.0,
                      thickness: 1,
                      color: Colors.grey[200],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      textDirection: TextDirection.rtl,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 14, bottom: 14),
                          child: Text(
                            "الاقدم",
                            style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.primaryDarkGrey
                                  : AppColors.containerColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(1),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.cancelInGroupPageD
                                            : AppColors.redLight,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Text(
                                      "$count",
                                      style: TextStyle(
                                          color: isDark
                                              ? AppColors.textLightBlack
                                              : AppColors.lightWithe,
                                          fontSize: 16),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "اعلان",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.backGroundDark,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(
                                  width: 6,
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: allImage.oldAnnouncements.length,
                        separatorBuilder: (context, index) => const Divider(
                              color: Color.fromRGBO(158, 158, 158, 1),
                              thickness: 0.2,
                              indent: 40,
                              endIndent: 40,
                            ),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 14, right: 14),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 18),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.navDarkGrey
                                              : AppColors.buttonLightGrey,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: SvgPicture.asset(
                                            "lib/assets/images/photo-album-svgrepo-com.svg"),
                                      ),
                                    ),
                                    Positioned(
                                      top: 2,
                                      right: 17,
                                      child: GestureDetector(
                                        onTap: () => _toggleFavorite(
                                            allImage.oldAnnouncements.first.id),
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: isDark
                                                  ? AppColors.textLightBlack
                                                  : AppColors.lightWithe),
                                          child: Icon(
                                            isFavorite
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            size: 14,
                                            color: isDark
                                                ? AppColors.cancelInGroupPageD
                                                : AppColors.redLight,
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Expanded(
                                    child: Column(
                                  textDirection: TextDirection.rtl,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: AutoSizeText(
                                        textAlign: TextAlign.right,
                                        allImage.oldAnnouncements.first.title,
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: isDark
                                                ? AppColors.textDarkTheme
                                                : AppColors.textLightBlack),
                                        maxLines: 2,
                                        minFontSize: 14,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: SvgPicture.asset(
                                              "lib/assets/images/calendar-days.svg"),
                                        ),
                                        const SizedBox(
                                          width: 6,
                                        ),
                                        const Text(
                                          ": تاريخ النشر",
                                          style: TextStyle(
                                              color: AppColors.lightfield,
                                              fontSize: 16),
                                        ),
                                        const SizedBox(
                                          width: 6,
                                        ),
                                        Text(
                                          allImage
                                              .oldAnnouncements.first.createdAt,
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: isDark
                                                  ? AppColors.primaryDarkBlue
                                                  : AppColors.primaryLightBlue),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 20, left: 12),
                                      child: Row(
                                        textDirection: TextDirection.rtl,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () async {
                                              try {
                                                final image =
                                                    await AnnouncementService()
                                                        .downloadAnnouncement(
                                                            token,
                                                            allImage
                                                                .oldAnnouncements
                                                                .first
                                                                .id);
                                                await OpenFilex.open(
                                                    image.path);
                                                showOverlayMessage(
                                                    context,
                                                    "تم تحميل الصورة بنجاح",
                                                    "يمكنك الآن روؤية الإعلان",
                                                    AlertType.success);
                                              } catch (e) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                      content: Text(
                                                          "خطأ أثناء تحميل الملف: $e")),
                                                );
                                              }
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? AppColors.navDarkGrey
                                                    : AppColors.buttonLightGrey,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                  textDirection:
                                                      TextDirection.rtl,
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
                                                  ]),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ))
                              ],
                            ),
                          );
                        }),
                  ],
                );
              });
        case AnnouncementFilter.administrative:
          return FutureBuilder<AnnouncementListModel>(
              future: AnnouncementService().getDoctorImageAnnouncements(token),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError ||
                    !snapshot.hasData ||
                    snapshot.data == null) {
                  return const Center(child: Text("فشل في جلب البيانات"));
                }
                final doctorImage = snapshot.data!;
                final int count = doctorImage.count;

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      textDirection: TextDirection.rtl,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 14, bottom: 14),
                          child: Text(
                            "الأحدث",
                            style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack),
                          ),
                        ),
                        Row(
                          children: List.generate(4, (index) {
                            final isSelected = index == selectedIndex;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: isSelected ? 14 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? isDark
                                        ? AppColors.primaryDarkBlue
                                        : AppColors.primaryLightBlue
                                    : isDark
                                        ? AppColors.navDarkGrey
                                        : AppColors.buttonLightGrey,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                    Container(
                      height: 140,
                      child: SizedBox(
                        height: 90,
                        child: PageView.builder(
                            controller: _pageController,
                            itemCount: 4,
                            reverse: true,
                            padEnds: false,
                            onPageChanged: (index) {
                              selectedIndexNotifier.value =
                                  doctorImage.latestAnnouncements.length -
                                      1 -
                                      index;
                            },
                            itemBuilder: (context, index) {
                              final announcement =
                                  doctorImage.latestAnnouncements[index];
                              return Padding(
                                // padding: const EdgeInsets.symmetric(horizontal: 8),
                                padding: const EdgeInsets.only(
                                  top: 12,
                                  bottom: 12,
                                ),
                                child: Align(
                                  alignment: Alignment.center,
                                  child: SizedBox(
                                    height: 140,
                                    child: ValueListenableBuilder<int>(
                                        valueListenable: selectedIndexNotifier,
                                        builder: (context, selectedIndex, _) {
                                          return AnimatedContainer(
                                            key:
                                                PageStorageKey(announcement.id),
                                            width: 380,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 6),
                                            duration: const Duration(
                                                milliseconds: 300),
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 4),
                                            decoration: BoxDecoration(
                                                color: isDark
                                                    ? AppColors.primaryDarkGrey
                                                    : AppColors.lightWitheGrey,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: isDark
                                                      ? AppColors
                                                          .borderContainer
                                                      : AppColors.lightfield,
                                                  width: 1,
                                                )),
                                            child: Row(
                                              textDirection: TextDirection.rtl,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          bottom: 14),
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 6,
                                                        vertical: 12),
                                                    decoration: BoxDecoration(
                                                      color: isDark
                                                          ? AppColors
                                                              .navDarkGrey
                                                          : AppColors
                                                              .primaryLightBlue,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    child: SvgPicture.asset(
                                                        "lib/assets/images/photo-album-svgrepo-com.svg"),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(right: 8),
                                                        child: AutoSizeText(
                                                          textAlign:
                                                              TextAlign.right,
                                                          doctorImage
                                                              .latestAnnouncements
                                                              .first
                                                              .title,
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: isDark
                                                                  ? AppColors
                                                                      .textDarkTheme
                                                                  : AppColors
                                                                      .textLightBlack),
                                                          maxLines: 2,
                                                          minFontSize: 14,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                        height: 2,
                                                      ),
                                                      Row(
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    right: 8),
                                                            child: SvgPicture.asset(
                                                                "lib/assets/images/calendar-days.svg"),
                                                          ),
                                                          const SizedBox(
                                                            width: 4,
                                                          ),
                                                          const Text(
                                                            ": تاريخ النشر",
                                                            style: TextStyle(
                                                                color: AppColors
                                                                    .lightfield,
                                                                fontSize: 12),
                                                          ),
                                                          const SizedBox(
                                                            width: 4,
                                                          ),
                                                          Text(
                                                            doctorImage
                                                                .latestAnnouncements
                                                                .first
                                                                .createdAt,
                                                            style: TextStyle(
                                                                color: isDark
                                                                    ? AppColors
                                                                        .primaryDarkBlue
                                                                    : AppColors
                                                                        .primaryLightBlue),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(
                                                        height: 4,
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .end,
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () async {
                                                              try {
                                                                final image = await AnnouncementService()
                                                                    .downloadAnnouncement(
                                                                        token,
                                                                        doctorImage
                                                                            .latestAnnouncements
                                                                            .first
                                                                            .id);
                                                                await OpenFilex
                                                                    .open(image
                                                                        .path);
                                                                showOverlayMessage(
                                                                    context,
                                                                    "تم تحميل الصورة بنجاح",
                                                                    "يمكنك الآن روؤية الإعلان",
                                                                    AlertType
                                                                        .success);
                                                              } catch (e) {
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(
                                                                  SnackBar(
                                                                      content: Text(
                                                                          "خطأ أثناء تحميل الملف: $e")),
                                                                );
                                                              }
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          10,
                                                                      vertical:
                                                                          2),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: isDark
                                                                    ? AppColors
                                                                        .navDarkGrey
                                                                    : AppColors
                                                                        .buttonLightGrey,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                              child: Row(
                                                                  textDirection:
                                                                      TextDirection
                                                                          .rtl,
                                                                  children: [
                                                                    SvgPicture
                                                                        .asset(
                                                                            "lib/assets/images/download-minimalistic-svgrepo-com.svg"),
                                                                    const SizedBox(
                                                                        width:
                                                                            6),
                                                                    const Text(
                                                                      "تنزيل",
                                                                      style: TextStyle(
                                                                          fontSize:
                                                                              11,
                                                                          color:
                                                                              AppColors.notSelectedFilter),
                                                                    ),
                                                                  ]),
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 8,
                                                          ),
                                                          Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(1),
                                                            decoration:
                                                                BoxDecoration(
                                                                    color: isDark
                                                                        ? AppColors
                                                                            .navDarkGrey
                                                                        : AppColors
                                                                            .lightWithe,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            25),
                                                                    border:
                                                                        Border
                                                                            .all(
                                                                      color: isDark
                                                                          ? AppColors
                                                                              .cancelInGroupPageD
                                                                          : AppColors
                                                                              .borderheartContainer,
                                                                      width: 1,
                                                                    )),
                                                            child: Icon(
                                                              Icons
                                                                  .favorite_border_outlined,
                                                              size: 20,
                                                              color: isDark
                                                                  ? AppColors
                                                                      .cancelInGroupPageD
                                                                  : AppColors
                                                                      .borderheartContainer,
                                                            ),
                                                          )
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        }),
                                  ),
                                ),
                              );
                            }),
                      ),
                    ),
                    Divider(
                      indent: 40.0,
                      endIndent: 40.0,
                      thickness: 1,
                      color: Colors.grey[200],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      textDirection: TextDirection.rtl,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 14, bottom: 14),
                          child: Text(
                            "الاقدم",
                            style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.primaryDarkGrey
                                  : AppColors.containerColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(1),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10),
                                    decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.cancelInGroupPageD
                                            : AppColors.redLight,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Text(
                                      "$count",
                                      style: TextStyle(
                                          color: isDark
                                              ? AppColors.textLightBlack
                                              : AppColors.lightWithe,
                                          fontSize: 16),
                                    ),
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Text(
                                  "اعلان",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.backGroundDark,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(
                                  width: 6,
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: doctorImage.oldAnnouncements.length,
                        separatorBuilder: (context, index) => const Divider(
                              color: Color.fromRGBO(158, 158, 158, 1),
                              thickness: 0.2,
                              indent: 40,
                              endIndent: 40,
                            ),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            child: Row(
                              textDirection: TextDirection.rtl,
                              children: [
                                Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 14, right: 14),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 18),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.navDarkGrey
                                              : AppColors.buttonLightGrey,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: SvgPicture.asset(
                                            "lib/assets/images/photo-album-svgrepo-com.svg"),
                                      ),
                                    ),
                                    Positioned(
                                      top: 2,
                                      right: 17,
                                      child: GestureDetector(
                                        onTap: () => _toggleFavorite(doctorImage
                                            .oldAnnouncements.first.id),
                                        child: Container(
                                          padding: const EdgeInsets.all(2),
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              color: isDark
                                                  ? AppColors.textLightBlack
                                                  : AppColors.lightWithe),
                                          child: Icon(
                                            isFavorite
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            size: 14,
                                            color: isDark
                                                ? AppColors.cancelInGroupPageD
                                                : AppColors.redLight,
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Expanded(
                                    child: Column(
                                  textDirection: TextDirection.rtl,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 8),
                                      child: AutoSizeText(
                                        textAlign: TextAlign.right,
                                        doctorImage
                                            .oldAnnouncements.first.title,
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: isDark
                                                ? AppColors.textDarkTheme
                                                : AppColors.textLightBlack),
                                        maxLines: 2,
                                        minFontSize: 14,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 2,
                                    ),
                                    Row(
                                      textDirection: TextDirection.rtl,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(right: 8),
                                          child: SvgPicture.asset(
                                              "lib/assets/images/calendar-days.svg"),
                                        ),
                                        const SizedBox(
                                          width: 6,
                                        ),
                                        const Text(
                                          ": تاريخ النشر",
                                          style: TextStyle(
                                              color: AppColors.lightfield,
                                              fontSize: 16),
                                        ),
                                        const SizedBox(
                                          width: 6,
                                        ),
                                        Text(
                                          doctorImage
                                              .oldAnnouncements.first.createdAt,
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: isDark
                                                  ? AppColors.primaryDarkBlue
                                                  : AppColors.primaryLightBlue),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          bottom: 20, left: 12),
                                      child: Row(
                                        textDirection: TextDirection.rtl,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () async {
                                              try {
                                                final image =
                                                    await AnnouncementService()
                                                        .downloadAnnouncement(
                                                            token,
                                                            doctorImage
                                                                .oldAnnouncements
                                                                .first
                                                                .id);
                                                await OpenFilex.open(
                                                    image.path);
                                                showOverlayMessage(
                                                    context,
                                                    "تم تحميل الصورة بنجاح",
                                                    "يمكنك الآن روؤية الإعلان",
                                                    AlertType.success);
                                              } catch (e) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                      content: Text(
                                                          "خطأ أثناء تحميل الملف: $e")),
                                                );
                                              }
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: isDark
                                                    ? AppColors.navDarkGrey
                                                    : AppColors.buttonLightGrey,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                  textDirection:
                                                      TextDirection.rtl,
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
                                                  ]),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ))
                              ],
                            ),
                          );
                        }),
                  ],
                );
              });
        case AnnouncementFilter.favorite:
          return FutureBuilder<FavoritsModel>(
              future: FavoritsService().getFavoritsImages(token),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError ||
                    !snapshot.hasData ||
                    snapshot.data == null) {
                  return const Center(child: Text("فشل في جلب البيانات"));
                }
                final favoritsImage = snapshot.data!;

                return Column(
                  children: [
                    if (favoritsImage.count != null) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        textDirection: TextDirection.rtl,
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 14, bottom: 14),
                            child: Text(
                              "المفضلة",
                              style: TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.primaryDarkGrey
                                    : AppColors.containerColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                textDirection: TextDirection.rtl,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(1),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.cancelInGroupPageD
                                              : AppColors.redLight,
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: Text(
                                        "${favoritsImage.count}",
                                        style: TextStyle(
                                            color: isDark
                                                ? AppColors.textLightBlack
                                                : AppColors.lightWithe,
                                            fontSize: 16),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    "اعلان",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? AppColors.textDarkTheme
                                          : AppColors.backGroundDark,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ] else ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        textDirection: TextDirection.rtl,
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 14, bottom: 14),
                            child: Text(
                              "المفضلة",
                              style: TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                  color: isDark
                                      ? AppColors.textDarkTheme
                                      : AppColors.textLightBlack),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: isDark
                                    ? AppColors.primaryDarkGrey
                                    : AppColors.containerColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                textDirection: TextDirection.rtl,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(1),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.cancelInGroupPageD
                                              : AppColors.redLight,
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      child: Text(
                                        "0",
                                        style: TextStyle(
                                            color: isDark
                                                ? AppColors.textLightBlack
                                                : AppColors.lightWithe,
                                            fontSize: 16),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  Text(
                                    "اعلان",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? AppColors.textDarkTheme
                                          : AppColors.backGroundDark,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                    if (favoritsImage.data != []) ...[
                      ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: favoritsImage.data.length,
                          separatorBuilder: (context, index) => const Divider(
                                color: Color.fromRGBO(158, 158, 158, 1),
                                thickness: 0.2,
                                indent: 40,
                                endIndent: 40,
                              ),
                          itemBuilder: (context, index) {
                            return SizedBox(
                              child: Row(
                                textDirection: TextDirection.rtl,
                                children: [
                                  Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 14, right: 14),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 14, vertical: 18),
                                          decoration: BoxDecoration(
                                            color: isDark
                                                ? AppColors.navDarkGrey
                                                : AppColors.buttonLightGrey,
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: SvgPicture.asset(
                                              "lib/assets/images/photo-album-svgrepo-com.svg"),
                                        ),
                                      ),
                                      Positioned(
                                        top: 2,
                                        right: 17,
                                        child: GestureDetector(
                                          onTap: () => _toggleFavorite(
                                              favoritsImage.data.first.id),
                                          child: Container(
                                            padding: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                color: isDark
                                                    ? AppColors.textLightBlack
                                                    : AppColors.lightWithe),
                                            child: Icon(
                                              isFavorite
                                                  ? Icons.favorite
                                                  : Icons.favorite_border,
                                              size: 14,
                                              color: isDark
                                                  ? AppColors.cancelInGroupPageD
                                                  : AppColors.redLight,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  Expanded(
                                      child: Column(
                                    textDirection: TextDirection.rtl,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8),
                                        child: AutoSizeText(
                                          textAlign: TextAlign.right,
                                          favoritsImage.data.first.title,
                                          style: TextStyle(
                                              fontSize: 20,
                                              color: isDark
                                                  ? AppColors.textDarkTheme
                                                  : AppColors.textLightBlack),
                                          maxLines: 2,
                                          minFontSize: 14,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 2,
                                      ),
                                      Row(
                                        textDirection: TextDirection.rtl,
                                        children: [
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(right: 8),
                                            child: SvgPicture.asset(
                                                "lib/assets/images/calendar-days.svg"),
                                          ),
                                          const SizedBox(
                                            width: 6,
                                          ),
                                          const Text(
                                            ": تاريخ النشر",
                                            style: TextStyle(
                                                color: AppColors.lightfield,
                                                fontSize: 16),
                                          ),
                                          const SizedBox(
                                            width: 6,
                                          ),
                                          Text(
                                            favoritsImage.data.first.createdAt,
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: isDark
                                                    ? AppColors.primaryDarkBlue
                                                    : AppColors
                                                        .primaryLightBlue),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 8,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 20, left: 12),
                                        child: Row(
                                          textDirection: TextDirection.rtl,
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            GestureDetector(
                                              onTap: () async {
                                                try {
                                                  final image =
                                                      await AnnouncementService()
                                                          .downloadAnnouncement(
                                                              token,
                                                              favoritsImage.data
                                                                  .first.id);
                                                  await OpenFilex.open(
                                                      image.path);
                                                  showOverlayMessage(
                                                      context,
                                                      "تم تحميل الصورة بنجاح",
                                                      "يمكنك الآن روؤية الإعلان",
                                                      AlertType.success);
                                                } catch (e) {
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                        content: Text(
                                                            "خطأ أثناء تحميل الملف: $e")),
                                                  );
                                                }
                                              },
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 12,
                                                        vertical: 2),
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? AppColors.navDarkGrey
                                                      : AppColors
                                                          .buttonLightGrey,
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Row(
                                                    textDirection:
                                                        TextDirection.rtl,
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
                                                    ]),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ))
                                ],
                              ),
                            );
                          }),
                    ] else ...[
                      Text("لا يوجد ملفات مفضلة ")
                    ]
                  ],
                );
              });
      }
    }

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 29),
              child: Container(
                decoration: BoxDecoration(
                  color:
                      isDark ? AppColors.textLightBlack : AppColors.lightWithe,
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
                  children: [
                    Row(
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
                          padding: const EdgeInsets.only(right: 14, bottom: 14),
                          child: Text(
                            "أعلانات الصور",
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
                    Padding(
                      padding: const EdgeInsets.only(top: 2, bottom: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        textDirection: TextDirection.rtl,
                        children: filters.reversed.map((filter) {
                          final isSelected = selectedFilter == filter;
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: GestureDetector(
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
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            AnnouncementsFilteredContent(),
          ],
        ),
      ),
    );
  }
}
