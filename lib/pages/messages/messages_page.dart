import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/pages/messages/messaging_page.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  final TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputTheme = Theme.of(context).inputDecorationTheme;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        textDirection: TextDirection.rtl,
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
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 23, vertical: 12),
                  child: Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Text(
                        "الرسائل",
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontSize: 38,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? AppColors.textDarkTheme
                                : AppColors.textLightBlack),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () {
                          _searchController.clear();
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
                          onChanged: (value) {},
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 4,
                )
              ],
            ),
          ),
          Expanded(
              child: ListView.separated(
            itemCount: 8,
            separatorBuilder: (context, index) => const Divider(
              color: Color.fromRGBO(158, 158, 158, 1),
              thickness: 0.2,
              indent: 12,
              endIndent: 12,
            ),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Container(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      textDirection: TextDirection.rtl,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.primaryDarkBlue
                                      : AppColors.primaryLightBlue,
                                  borderRadius: BorderRadius.circular(34)),
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: isDark
                                    ? SvgPicture.asset(
                                        "lib/assets/images/dark/bookmark-3 (1).svg",
                                        fit: BoxFit.scaleDown)
                                    : SvgPicture.asset(
                                        "lib/assets/images/light/bookmark-3.svg",
                                        fit: BoxFit.scaleDown),
                              )),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 10),
                                child: Text(
                                  "الرسائل المحفوظة",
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
                                    "أي رسالة مهما كانت",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: isDark
                                          ? AppColors.messageColor
                                          : AppColors.lightfield,
                                    ),
                                  ),
                                  Text(
                                    "05:34 م",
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
                    ),
                  ),
                );
              } else {
                return Container(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(34),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(34),
                              child: Image.asset(
                                "lib/assets/images/carmen.jpg",
                                fit: BoxFit.cover,
                              ),
                            ),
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
                                  "كارمن الشوفي",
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
                                    "أي رسالة مهما كانت",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: isDark
                                          ? AppColors.messageColor
                                          : AppColors.lightfield,
                                    ),
                                  ),
                                  Text(
                                    "05:34 م",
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
                    ),
                  ),
                );
              }
            },
          ))
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MessagingPage()),
          );
          print("فتح الرسائل");
        },
        backgroundColor:
            isDark ? AppColors.primaryDarkBlue : AppColors.primaryLightBlue,
        elevation: 0,
        child: isDark
            ? SvgPicture.asset(
                "lib/assets/images/dark/conversation-symbol-svgrepo-com (1).svg",
                fit: BoxFit.scaleDown)
            : SvgPicture.asset(
                "lib/assets/images/light/conversation-symbol-svgrepo-com.svg",
                fit: BoxFit.scaleDown),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
