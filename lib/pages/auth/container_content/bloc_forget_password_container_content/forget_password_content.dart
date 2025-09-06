import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_forget_password_container_content/bloc/forget_password_content_bloc.dart';
import 'package:my_college/widget/auth/password_animation/animated_image_switcher.dart';
import 'package:my_college/widget/auth/password_animation/rotating_svg_widget.dart';

class ForgetPasswordContent extends StatelessWidget {
  final VoidCallback onBack;
  final double targetRotation;

  const ForgetPasswordContent({
    super.key,
    required this.onBack,
    required this.targetRotation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ForgetPasswordContentBloc(),
      child: Builder(builder: (context) {
        return BlocListener<ForgetPasswordContentBloc,
            ForgetPasswordContentState>(
          listener: (context, state) {
            if (state is ForgetPasswordBackNavigation) {
              onBack();
            }
          },
          child: BlocBuilder<ForgetPasswordContentBloc,
              ForgetPasswordContentState>(builder: (context, state) {
            return Column(
              key: const ValueKey('forget_password'),
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 9.0),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context
                            .read<ForgetPasswordContentBloc>()
                            .add(BackButtonPressed());
                      },
                      child: Text('رجوع',
                          style: TextStyle(
                              fontSize: 28,
                              color:
                                  Theme.of(context).colorScheme.onSecondary)),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 23),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      RotatingSvgWidget(targetRotation: targetRotation),
                      const AnimatedImageSwitcher(
                        assetPath: "lib/assets/images/Typewriter-bro.svg",
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Text(
                    "نسيت كلمة المرور ؟",
                    style: TextStyle(
                        fontSize: 48,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Text("يرجى ادخال عنوان بريدك الالكتروني",
                    style: TextStyle(
                        fontSize: 22,
                        color: Theme.of(context).colorScheme.onSecondary,
                        fontWeight: FontWeight.bold)),
                Text("لتتلقى رمز التحقق عليه",
                    style: TextStyle(
                        fontSize: 22,
                        color: Theme.of(context).colorScheme.onSecondary,
                        fontWeight: FontWeight.bold))
              ],
            );
          }),
        );
      }),
    );
  }
}
