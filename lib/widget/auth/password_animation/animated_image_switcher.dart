import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AnimatedImageSwitcher extends StatelessWidget {
  // final int imageIndex;
  final double width;
  final double height;
  final String assetPath;

  const AnimatedImageSwitcher({
    super.key,
    // required this.imageIndex,
    this.width = 194,
    this.height = 194,
    required this.assetPath ,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      child: SvgPicture.asset(
        assetPath,
        //key: ValueKey(imageIndex),
        width: width,
        height: height,
      ),
    );
  }
}
