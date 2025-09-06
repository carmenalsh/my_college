import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RotatingSvgWidget extends StatelessWidget {
  final double targetRotation;
  final double width;
  final double height;
  final String assetPath;

  const RotatingSvgWidget({
    super.key,
    required this.targetRotation,
    this.width = 210,
    this.height = 210,
    this.assetPath = 'lib/assets/images/Path 633.svg',
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      key: ValueKey(targetRotation),
      tween: Tween<double>(begin: 0.0, end: targetRotation),
      duration: Duration(
        milliseconds: (800 * targetRotation.abs() / 0.60).round(),
      ),
      curve: Curves.easeInOut,
      builder: (context, angle, child) {
        return Transform.rotate(
          angle: angle * 2 * 3.1415926535, 
          child: SvgPicture.asset(
            assetPath,
            width: width,
            height: height,
          ),
        );
      },
    );
  }
}
