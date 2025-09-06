import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/main.dart';
import 'package:my_college/model/notification/notification_list_model.dart';
import 'package:my_college/services/notifiction_service.dart';

final token = prefs.getString('token') ?? '';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: FutureBuilder<List<NotificationListModel>>(
          future: NotifictionService().getNotificationList(token),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError ||
                !snapshot.hasData ||
                snapshot.data == null) {
              return const Center(child: Text("فشل في جلب البيانات"));
            }
            final listNotification = snapshot.data!;
            return Column(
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
                            "الأشعارات",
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
                if (listNotification.isNotEmpty) ...[
                  Expanded(
                      child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: ListView.separated(
                      itemCount: listNotification.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: Color.fromRGBO(158, 158, 158, 1),
                        thickness: 0.2,
                        indent: 12,
                        endIndent: 12,
                      ),
                      itemBuilder: (context, index) {
                        return Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(34),
                                ),
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(34),
                                    child: SizedBox(
                                      width: 12,
                                      height: 13,
                                      child: SvgPicture.asset(
                                        "lib/assets/images/icons/notification.svg",
                                      ),
                                    )),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 10),
                                    child: Text(
                                      listNotification.first.title,
                                      style: TextStyle(
                                        fontSize: 25,
                                        color: isDark
                                            ? AppColors.textDarkTheme
                                            : AppColors.textLightBlack,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    textDirection: TextDirection.rtl,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        listNotification.first.body,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: isDark
                                              ? AppColors.messageColor
                                              : AppColors.lightfield,
                                        ),
                                      ),
                                      Text(
                                        listNotification.first.date,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: isDark
                                              ? AppColors.messageColor
                                              : AppColors.lightfield,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ))
                ] else ...[
                  Expanded(
                    child: Center(
                      child: Text(
                        "لا توجد اشعارات ",
                        style: TextStyle(
                            fontSize: 24,
                            color: isDark
                                ? AppColors.textDarkTheme
                                : AppColors.textLightBlack),
                      ),
                    ),
                  )
                ]
              ],
            );
          }),
    );
  }
}
