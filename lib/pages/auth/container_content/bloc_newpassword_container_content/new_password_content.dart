import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_newpassword_container_content/bloc/newpassword_content_bloc.dart';
import 'package:my_college/widget/auth/password_animation/animated_image_switcher.dart';
import 'package:my_college/widget/auth/password_animation/rotating_svg_widget.dart';

class NewPasswordContent extends StatelessWidget {
  final VoidCallback onBack;
  final double targetRotation;

  const NewPasswordContent({
    super.key,
    required this.onBack,
    required this.targetRotation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NewpasswordContentBloc(),
      child: Builder(builder: (context) {
        return BlocListener<NewpasswordContentBloc, NewpasswordContentState>(
          listener: (context, state) {
            if (state is NewpasswordBackNavigation) {
              onBack();
            }
          },
          child: BlocBuilder<NewpasswordContentBloc, NewpasswordContentState>(
              builder: (context, state) {
            return Column(
              key: const ValueKey('new_password'),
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
                            .read<NewpasswordContentBloc>()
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
                        assetPath: "lib/assets/images/Typewriter-bro (3).svg",
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Text(
                    "انشاء كلمة مرور جديدة",
                    style: TextStyle(
                        fontSize: 48,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Text("يجب أن تكون كلمة المرور الجديدة",
                    style: TextStyle(
                        fontSize: 22,
                        color: Theme.of(context).colorScheme.onSecondary,
                        fontWeight: FontWeight.bold)),
                Text("مختلفة عن السابقة",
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
