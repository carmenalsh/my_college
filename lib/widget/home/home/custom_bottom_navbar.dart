// custom_bottom_nav_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/pages/groups/groups_page.dart';
import 'package:my_college/pages/home/home_page.dart';
import 'package:my_college/pages/messages/messages_page.dart';
import 'package:my_college/pages/profile/profile_page.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const MessagesPage(),
    const GroupsPage(),
    const ProfilePage(),
  ];

  final List<String> _labels = [
    'الرئيسية',
    'محادثات',
    'غروبات',
    'البروفايل',
  ];

  final List<String> iconsImage = [
    "lib/assets/images/icons/nav_bar_icon/home-3 (1).svg",
    "lib/assets/images/icons/nav_bar_icon/msgs.svg",
    "lib/assets/images/icons/nav_bar_icon/users.svg",
    "lib/assets/images/icons/nav_bar_icon/profile-svgrepo-com.svg",
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Center(child: _pages[_selectedIndex]),
      bottomNavigationBar: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Theme.of(context).navigationBarTheme.backgroundColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0,
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
          // border: Border(
          //   top: BorderSide(color: Colors.grey, width: 0.3),
          // ),
        ),
        child: Row(
          textDirection: TextDirection.rtl,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(iconsImage.length, (index) {
            final isSelected = _selectedIndex == index;
            return GestureDetector(
              onTap: () => _onItemTapped(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 900),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: isSelected
                    ? BoxDecoration(
                        color: isDark
                            ? AppColors.navDarkGrey
                            : AppColors.secondaryLightBlue,
                        borderRadius: BorderRadius.circular(20),
                      )
                    : null,
                child: Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    SvgPicture.asset(
                      iconsImage[index],
                      color: isSelected
                          ? isDark
                              ? AppColors.primaryDarkBlue
                              : AppColors.primaryLightBlue
                          : isDark
                              ? AppColors.textDarkTheme
                              : Colors.black54,
                    ),
                    if (isSelected)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: Text(
                          _labels[index],
                          style: TextStyle(
                            color: isDark
                                ? AppColors.primaryDarkBlue
                                : AppColors.primaryLightBlue,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
