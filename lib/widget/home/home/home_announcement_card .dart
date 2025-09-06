import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AnnouncementCard extends StatelessWidget {
  final String title;
  final int count;
  final Color titleColor;
  final String countText;
  final Color backgroundColor;
  final Color iconContainerColor;
  final Color iconColor;

  final Color textColor;

  final Color backGroundContainerColor;
  final Color borderContainerColor;
  final Color lineColor;
  final String imagePath;
  final String icon;
  //final VoidCallback onTap;

  const AnnouncementCard({
    super.key,
    required this.title,
    required this.countText,
    required this.backgroundColor,
    required this.lineColor,
    required this.imagePath,
    required this.icon,
    required this.iconContainerColor,
    required this.borderContainerColor,
    required this.titleColor,
    required this.backGroundContainerColor,
    required this.textColor,
    required this.iconColor, required this.count,
    //required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      //onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 13),
              padding: const EdgeInsets.only(
                  right: 16, top: 5, bottom: 10, left: 70),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          color: backGroundContainerColor,
                          borderRadius: BorderRadius.circular(23),
                          border: Border.all(
                            color: borderContainerColor,
                            width: 1.2,
                          ),
                        ),
                        child: Text(
                          countText,
                          style: TextStyle(fontSize: 12, color: titleColor),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          color: iconContainerColor,
                          borderRadius: BorderRadius.circular(23),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "$count",
                              style: TextStyle(
                                color: textColor,
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            SvgPicture.asset(
                              icon,
                              color: iconColor,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            Positioned(
              left: 160,
              top: 26,
              child: Container(
                height: 60,
                width: 2,
                color: lineColor,
              ),
            ),
            Positioned(
              // top: title == "إعلانات الملفات" ? 1 : 6,
              bottom: title == "إعلانات الملفات" ? -8 : 0,
              left: 12,
              child: Container(
                height: title == "إعلانات الملفات" ? 110 : 96,
                width: title == "إعلانات الملفات" ? 110 : 108,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Colors.transparent,
                ),
                child: SvgPicture.asset(
                  imagePath,
                  //fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
