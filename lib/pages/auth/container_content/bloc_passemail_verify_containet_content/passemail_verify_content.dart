import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_passemail_verify_containet_content/bloc/passemail_content_bloc.dart';
import 'package:my_college/widget/auth/password_animation/animated_image_switcher.dart';
import 'package:my_college/widget/auth/password_animation/rotating_svg_widget.dart';

class PassEmailVerifyContent extends StatelessWidget {
  final VoidCallback onBack;
  final double targetRotation;

  const PassEmailVerifyContent({
    super.key,
    required this.onBack,
    required this.targetRotation,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PassemailContentBloc(),
      child: Builder(builder: (context) {
        return BlocListener<PassemailContentBloc, PassemailContentState>(
          listener: (context, state) {
            if (state is PassemailBackNavigation) {
              onBack();
            }
          },
          child: BlocBuilder<PassemailContentBloc, PassemailContentState>(
              builder: (context, state) {
            return Column(
              key: const ValueKey('passemail_verify'),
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
                            .read<PassemailContentBloc>()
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
                  child: Stack(alignment: Alignment.center, children: [
                    RotatingSvgWidget(targetRotation: targetRotation),
                    const AnimatedImageSwitcher(
                      assetPath: "lib/assets/images/Typewriter-bro (2).svg",
                    ),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 50),
                  child: Text(
                    "تأكيد البريد المدخل",
                    style: TextStyle(
                        fontSize: 48,
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Text("الرجاء ادخال الرمز المكون من ستة",
                    style: TextStyle(
                        fontSize: 22,
                        color: Theme.of(context).colorScheme.onSecondary,
                        fontWeight: FontWeight.bold)),
                Text("أرقام الى بريدك الخاص",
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
