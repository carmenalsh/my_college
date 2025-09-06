import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/home/home_data/home_data.dart';
import 'package:my_college/model/home/for_you_models/schedule_model.dart';
import 'package:my_college/pages/announcement/files_announcement_page.dart';
import 'package:my_college/pages/announcement/photo_announcement_page.dart';
import 'package:my_college/pages/notification/notification_page.dart';
import 'package:my_college/services/home_service.dart';
import 'package:my_college/services/notifiction_service.dart';
import 'package:my_college/widget/home/home/home_announcement_card%20.dart';
import 'package:my_college/widget/home/home/purchases_pie_chart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<HomeData> futureHomeData;
  int selectedIndex = 2;
  @override
  void initState() {
    super.initState();
    futureHomeData = getAllData();
  }

  Future<HomeData> getAllData() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final name = prefs.getString('name') ?? 'مرحباً';
    final getInfoForYou = await HomeService().getInfoForYou(token);
    final getNotificatinCount =
        await NotifictionService().getNotificationCount(token);
    final getAnnouncements = await HomeService().getAnnouncements(token);
    final getNumbersStatistics =
        await HomeService().getNumbersStatistics(token);
    final getFlowChartStatistics =
        await HomeService().getFlowChartStatistics(token);
    if (getInfoForYou == null ||
        getAnnouncements == null ||
        getFlowChartStatistics == null ||
        getNumbersStatistics == null) {
      throw Exception("Some data is missing");
    }
    return HomeData(
      info: getInfoForYou,
      announcements: getAnnouncements,
      data: getNumbersStatistics,
      flowchart: getFlowChartStatistics,
      userName: name,
      notificationCount: getNotificatinCount,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // late final String token;
    List<String> iconsImage = [
      "lib/assets/images/icons/form-elements-svgrepo-com.svg",
      "lib/assets/images/icons/form-dropdown-svgrepo-com.svg",
      "lib/assets/images/icons/Path 9407.svg",
    ];
    List<String> titles = [
      "موعد تقديم استمارة 1",
      "موعد تقديم استمارة 2",
      "موعد المقابلات النهائية",
    ];

    final PageController _pageController =
        PageController(viewportFraction: 0.90);
    // final PageController _pageController = PageController(viewportFraction: 0.89, initialPage: 2);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
            child: FutureBuilder<HomeData>(
                future: futureHomeData,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (snapshot.hasError ||
                      !snapshot.hasData ||
                      snapshot.data == null) {
                    return const Center(child: Text("فشل في جلب البيانات"));
                  }
                  final schedule = snapshot.data!.info;
                  final announcements = snapshot.data!.announcements;
                  final flowChart = snapshot.data!.flowchart;
                  final numbersStatistics = snapshot.data!.data.data;
                  final notificationCount =
                      snapshot.data!.notificationCount.count;
                  int doctorsCount = numbersStatistics.doctorsCount;
                  int studentsCount = numbersStatistics.studentsCount;
                  int groupsCount = numbersStatistics.groupsCount;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 10, right: 12, left: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            if (notificationCount != 0) ...[
                              Stack(
                                children: [
                                  InkWell(
                                    onTap: () {
                                       Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const NotificationPage()),
                          );
                                    },
                                    child: Container(
                                      height: 42,
                                      width: 42,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isDark
                                            ? AppColors.primaryDarkGrey
                                            : AppColors.lightWitheGrey,
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: Center(
                                        child: SvgPicture.asset(
                                            "lib/assets/images/icons/notification.svg"),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.cancelInGroupPageD
                                            : AppColors.redLight,
                                        borderRadius:
                                            BorderRadius.circular(25)),
                                    child: Text(
                                      "$notificationCount",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.lightWithe,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ] else ...[
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const NotificationPage()),
                          );
                                },
                                child: Container(
                                  height: 42,
                                  width: 42,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDark
                                        ? AppColors.primaryDarkGrey
                                        : AppColors.lightWitheGrey,
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Center(
                                    child: SvgPicture.asset(
                                        "lib/assets/images/icons/notification.svg"),
                                  ),
                                ),
                              ),
                            ],
                            Row(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 9),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    height: 33,
                                    // width: 180,
                                    //alignment: Alignment.centerRight,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: isDark
                                          ? AppColors.primaryDarkGrey
                                          : AppColors.lightWitheGrey,
                                    ),
                                    child: Text(
                                      snapshot.data!.userName,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: isDark
                                            ? AppColors.textDarkTheme
                                            : AppColors.textLightGrey,
                                        fontSize: 19,
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 42,
                                  width: 42,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  clipBehavior: Clip.antiAlias,
                                  child: Image.asset(
                                    "lib/assets/images/Dr.Rawan.jpg",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 18, left: 10, right: 20, bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: List.generate(titles.length, (index) {
                                final isSelected = index == selectedIndex;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 4),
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
                            Text(
                              "من أجلك",
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? AppColors.textDarkTheme
                                    : AppColors.textLightBlack,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 75,
                        child: Row(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: SizedBox(
                                  // height: 80,
                                  child: PageView.builder(
                                    controller: _pageController,
                                    itemCount: titles.length,
                                    reverse: true,
                                    onPageChanged: (index) {
                                      setState(() {
                                        selectedIndex =
                                            titles.length - 1 - index;
                                      });
                                    },
                                    itemBuilder: (context, index) {
                                      String remainingValue = "";
                                      String dateValue = "";
                                      String startValue = "";
                                      String endValue = "";

                                      if (index == 0) {
                                        remainingValue = schedule
                                            .form1.remaining
                                            .replaceAll(RegExp(r'[^0-9]'), '');
                                        dateValue = schedule.form1.remaining
                                            .replaceAll(
                                                RegExp(r'[^\u0600-\u06FF]'),
                                                '');
                                        startValue = schedule.form1.start;
                                        endValue = schedule.form1.end;
                                      } else if (index == 1) {
                                        remainingValue = schedule
                                            .form2.remaining
                                            .replaceAll(RegExp(r'[^0-9]'), '');
                                        dateValue = schedule.form2.remaining
                                            .replaceAll(
                                                RegExp(r'[^\u0600-\u06FF]'),
                                                '');
                                        startValue = schedule.form2.start;
                                        endValue = schedule.form2.end;
                                      } else if (index == 2) {
                                        remainingValue = schedule
                                            .interview.remaining
                                            .replaceAll(RegExp(r'[^0-9]'), '');
                                        dateValue = schedule.interview.remaining
                                            .replaceAll(
                                                RegExp(r'[^\u0600-\u06FF]'),
                                                '');
                                        startValue = schedule.interview.start;
                                        endValue = schedule.interview.end;
                                      }
                                      return AnimatedContainer(
                                        duration:
                                            const Duration(milliseconds: 300),
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 0.3, horizontal: 4),
                                        padding: const EdgeInsets.only(left: 8),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.primaryDarkGrey
                                              : AppColors.lightWitheGrey,
                                          borderRadius:
                                              BorderRadius.circular(70),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              height: 52,
                                              width: 65,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: isDark
                                                    ? AppColors.primaryDarkBlue
                                                    : AppColors
                                                        .primaryLightBlue,
                                              ),
                                              child: Center(
                                                child: Stack(
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 18),
                                                      child: Center(
                                                        child: Text(
                                                          remainingValue,
                                                          style: TextStyle(
                                                              color: isDark
                                                                  ? AppColors
                                                                      .backSvgDark
                                                                  : AppColors
                                                                      .lightWithe,
                                                              fontSize: 29,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 28, left: 4),
                                                      child: Center(
                                                        child: Text(
                                                          dateValue,
                                                          style: TextStyle(
                                                              color: isDark
                                                                  ? AppColors
                                                                      .backSvgDark
                                                                  : AppColors
                                                                      .lightWithe,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                // mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    titles[index],
                                                    style: TextStyle(
                                                      fontSize: 23,
                                                      color: isDark
                                                          ? AppColors
                                                              .textDarkTheme
                                                          : AppColors
                                                              .textLightBlack,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                    textDirection:
                                                        TextDirection.rtl,
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Container(
                                                    // height: 25,
                                                    //width: 118,

                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15),
                                                      color: isDark
                                                          ? AppColors
                                                              .navDarkGrey
                                                          : AppColors
                                                              .buttonLightGrey,
                                                    ),
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: 4),
                                                      child: Row(
                                                        textDirection:
                                                            TextDirection.rtl,
                                                        children: [
                                                          Text("بدء",
                                                              style: TextStyle(
                                                                  fontSize: 13,
                                                                  color: isDark
                                                                      ? AppColors
                                                                          .textHomeDarkGrey
                                                                      : AppColors
                                                                          .textHomeGrey)),
                                                          const SizedBox(
                                                              width: 5),
                                                          Text(startValue,
                                                              style: TextStyle(
                                                                  fontSize: 13,
                                                                  color: isDark
                                                                      ? AppColors
                                                                          .textHomeDarkGrey
                                                                      : AppColors
                                                                          .textHomeGrey)),
                                                          const SizedBox(
                                                              width: 8),
                                                          const Text("|"),
                                                          const SizedBox(
                                                              width: 8),
                                                          Text("انتهاء",
                                                              style: TextStyle(
                                                                  fontSize: 13,
                                                                  color: isDark
                                                                      ? AppColors
                                                                          .textHomeDarkGrey
                                                                      : AppColors
                                                                          .textHomeGrey)),
                                                          const SizedBox(
                                                              width: 5),
                                                          Text(endValue,
                                                              style: TextStyle(
                                                                  fontSize: 13,
                                                                  color: isDark
                                                                      ? AppColors
                                                                          .textHomeDarkGrey
                                                                      : AppColors
                                                                          .textHomeGrey)),
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8),
                                              child: Container(
                                                height: 562,
                                                width: 65,
                                                decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child: SvgPicture.asset(
                                                    iconsImage[index],
                                                    color: isDark
                                                        ? AppColors
                                                            .textDarkTheme
                                                        : null,
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6, right: 20),
                        child: Text(
                          "قسم الإعلانات",
                          style: TextStyle(
                              fontSize: 26,
                              color: isDark
                                  ? AppColors.textDarkTheme
                                  : AppColors.textLightBlack,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.right,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const FilesAnnouncementPage()),
                          );
                        },
                        child: AnnouncementCard(
                          title: "إعلانات الملفات",
                          titleColor: isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue,
                          countText: announcements
                              .fileAnnouncements.administrativeCount,
                          backgroundColor: isDark
                              ? AppColors.primaryDarkGrey
                              : AppColors.secondaryLightBlue,
                          iconContainerColor: isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue,
                          borderContainerColor: isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue,
                          lineColor: isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue,
                          imagePath: "lib/assets/images/File bundle-bro.svg",
                          icon: "lib/assets/images/icons/ICON.svg",
                          backGroundContainerColor: isDark
                              ? AppColors.primaryDarkGrey
                              : AppColors.lightWithe,
                          textColor: isDark
                              ? AppColors.backGroundDark
                              : AppColors.lightWithe,
                          iconColor: isDark
                              ? AppColors.backGroundDark
                              : AppColors.lightWithe,
                          count: announcements.fileAnnouncements.count,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const PhotoAnnouncementPage()),
                          );
                        },
                        child: AnnouncementCard(
                          title: "إعلانات الصور",
                          titleColor: isDark
                              ? AppColors.yellowDark
                              : AppColors.yellowLight,
                          countText: announcements
                              .imageAnnouncements.administrativeCount,
                          backgroundColor: isDark
                              ? AppColors.primaryDarkGrey
                              : AppColors.secondaryYellowLight,
                          iconContainerColor: isDark
                              ? AppColors.yellowDark
                              : AppColors.yellowLight,
                          borderContainerColor: isDark
                              ? AppColors.yellowDark
                              : AppColors.yellowLight,
                          lineColor: isDark
                              ? AppColors.yellowDark
                              : AppColors.yellowLight,
                          imagePath:
                              "lib/assets/images/File bundle-bro (1).svg",
                          icon:
                              "lib/assets/images/icons/photo-svgrepo-com (1).svg",
                          backGroundContainerColor: isDark
                              ? AppColors.primaryDarkGrey
                              : AppColors.lightWithe,
                          textColor: isDark
                              ? AppColors.backGroundDark
                              : AppColors.lightWithe,
                          iconColor: isDark
                              ? AppColors.backGroundDark
                              : AppColors.lightWithe,
                          count: announcements.imageAnnouncements.count,
                          // onTap: () {
                          //   Navigator.push(context, MaterialPageRoute(
                          //     builder: (_) => const ImageAdsPage(),
                          //   ));
                          // },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6, right: 20),
                        child: Text(
                          "احصائيات",
                          style: TextStyle(
                              fontSize: 26,
                              color: isDark
                                  ? AppColors.textDarkTheme
                                  : AppColors.textLightBlack,
                              fontWeight: FontWeight.bold),
                          textAlign: TextAlign.right,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Row(
                          textDirection: TextDirection.rtl,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                SvgPicture.asset(
                                    "lib/assets/images/icons/status-svgrepo-com.svg"),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  "عدد المشرفين",
                                  style: TextStyle(
                                    color: isDark
                                        ? AppColors.textHomeDarkGrey
                                        : AppColors.textHomeGrey,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 21,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.primaryDarkGrey
                                          : AppColors.secondaryLightBlue,
                                      borderRadius: BorderRadius.circular(23),
                                    ),
                                    child: Text(
                                      "$doctorsCount",
                                      style: const TextStyle(
                                          color: AppColors.primaryLightBlue,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600),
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
                                    "lib/assets/images/icons/tags.svg"),
                                // SizedBox(
                                //   height: 1,
                                // ),
                                Text(
                                  "عدد المجموعات",
                                  style: TextStyle(
                                    color: isDark
                                        ? AppColors.textHomeDarkGrey
                                        : AppColors.textHomeGrey,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 21,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.primaryDarkGrey
                                          : AppColors.secondaryYellowLight,
                                      borderRadius: BorderRadius.circular(23),
                                    ),
                                    child: Text(
                                      "$groupsCount",
                                      style: const TextStyle(
                                          color: AppColors.yellowLight,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600),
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
                                    "lib/assets/images/icons/expand-2.svg"),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text(
                                  "عدد الطلاب",
                                  style: TextStyle(
                                    color: isDark
                                        ? AppColors.textHomeDarkGrey
                                        : AppColors.textHomeGrey,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 21,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 18,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.primaryDarkGrey
                                          : AppColors.secondaryRedLight,
                                      borderRadius: BorderRadius.circular(23),
                                    ),
                                    child: Text(
                                      "$studentsCount",
                                      style: const TextStyle(
                                          color: AppColors.redLight,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 25),
                        child: Container(
                          height: 230,
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.primaryDarkGrey
                                : AppColors.lightWitheGrey,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: isDark
                                  ? AppColors.navDarkGrey
                                  : AppColors.buttonLightGrey,
                              width: 3,
                            ),
                          ),
                          child: PurchasesPieChart(
                            studentsCount: flowChart.studentsCount,
                            form1: flowChart.form1,
                            form2: flowChart.form2,
                            interviews: flowChart.interviews,
                          ),
                        ),
                      )
                    ],
                  );
                })),
      ),
    );
  }
}
