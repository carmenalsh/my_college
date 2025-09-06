import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/model/conversation/start_messaging/users_model.dart';
import 'package:my_college/pages/groups/groups_page.dart';
import 'package:my_college/services/conversation_service.dart';
import 'package:my_college/widget/show_overlay_message.dart';

class MessagingPage extends StatefulWidget {
  const MessagingPage({super.key});

  @override
  State<MessagingPage> createState() => _MessagingPageState();
}

enum MessagesFilter {
  groupModerators,
  // unread,
  all,
}

extension GroupsFilterAction on MessagesFilter {
  void onTapAction(State state) {
    final currentState = state as _MessagingPageState;
    currentState.setState(() {
      currentState.selectedFilter = this;
    });
  }
}

extension GroupsFilterExtension on MessagesFilter {
  String get label {
    switch (this) {
      case MessagesFilter.groupModerators:
        return "مشرفين المجموعات";
      // case MessagesFilter.unread:
      //   return "غير مقروءة";
      case MessagesFilter.all:
        return "الكل";
    }
  }
}

class _MessagingPageState extends State<MessagingPage> {
  MessagesFilter selectedFilter = MessagesFilter.all;
  User? selectedUser;

  List<User> allUsersList = [];
  List<User> groupModeratorsList = [];

  final List<MessagesFilter> filters = MessagesFilter.values;
  final ConversationService _conversationService = ConversationService();

  late Future<void> _fetchUsersFuture;

  @override
  void initState() {
    super.initState();
    _fetchUsersFuture = _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    final token = _conversationService.token;
    if (token == null) return;

    final response = await _conversationService.getUsersToMessaging(token);
    if (response != null) {
      setState(() {
        allUsersList = response.all;
        groupModeratorsList = response.adminGroups;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    List<User> currentUsers;
    switch (selectedFilter) {
      case MessagesFilter.all:
        currentUsers = allUsersList;
        break;
      case MessagesFilter.groupModerators:
        currentUsers = groupModeratorsList;
        break;
    }

    return Scaffold(
      body: FutureBuilder(
        future: _fetchUsersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("حدث خطأ أثناء جلب البيانات"));
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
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
                child: Padding(
                  padding: const EdgeInsets.only(top: 29),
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
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 14, bottom: 14),
                            child: Text(
                              "الرسائل",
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
                            return GestureDetector(
                              onTap: () => filter.onTapAction(this),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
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
              Expanded(
                child: ListView.separated(
                  itemCount: currentUsers.length,
                  separatorBuilder: (context, index) => const Divider(
                    color: Color.fromRGBO(158, 158, 158, 1),
                    thickness: 0.2,
                    indent: 12,
                    endIndent: 12,
                  ),
                  itemBuilder: (context, index) {
                    final user = currentUsers[index];
                    final isSelected = selectedUser == user;
                    final userProfileImage = user.profileImage;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedUser = user;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 2),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          textDirection: TextDirection.rtl,
                          children: [
                            Container(
                              width: 55,
                              height: 55,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(34),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(34),
                                child: userProfileImage != null
                                    ? Image.network(
                                        userProfileImage,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Image.asset(
                                            "lib/assets/images/carmen.jpg",
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      )
                                    : Image.asset(
                                        isDark
                                            ? "lib/assets/images/dark/non_photo_dark.jpg"
                                            : "lib/assets/images/light/non_photo.jpg",
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: Text(
                                user.name,
                                style: TextStyle(
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.textLightBlack,
                                    fontSize: 22),
                              ),
                            ),
                            Spacer(),
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: isSelected
                                  ? isDark
                                      ? AppColors.primaryDarkBlue
                                      : AppColors.primaryLightBlue
                                  : isDark
                                      ? AppColors.primaryDarkBlue
                                      : AppColors.primaryLightBlue,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async{
         if (selectedUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("يرجى اختيار مستخدم أولاً")),
      );
      return;
    }

    final result = await _conversationService.createConversation(selectedUser!.id,token);

    if (result != null && result.statusCode == 201) {
       showOverlayMessage(
                context, result.title, result.body, AlertType.success);
    
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("حدث خطأ أثناء إنشاء المحادثة")),
      );
    }
        },
        backgroundColor:
            isDark ? AppColors.primaryDarkBlue : AppColors.primaryLightBlue,
        elevation: 0,
        child: isDark
            ? SvgPicture.asset("lib/assets/images/dark/Group 3190.svg",
                fit: BoxFit.scaleDown)
            : SvgPicture.asset("lib/assets/images/light/Group 3190 (1).svg",
                fit: BoxFit.scaleDown),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
