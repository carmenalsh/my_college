import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/bloc/welcome_content_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/bloc/welcome_content_event.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/bloc/welcome_content_state.dart';
import 'package:my_college/widget/auth/custom_button.dart';
import 'package:auto_size_text/auto_size_text.dart';

class WelcomeContent extends StatelessWidget {
  final VoidCallback onLoginTap;
  final VoidCallback onSignupTap;

  const WelcomeContent({
    super.key,
    required this.onLoginTap,
    required this.onSignupTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocListener<WelcomeBloc, WelcomeState>(
        listener: (context, state) {
          if (state is NavigateToLogin) {
            onLoginTap();
          } else if (state is NavigateToSignup) {
            onSignupTap();
          }
        },
        child: Column(
          key: const ValueKey('welcome'),
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 6,
              width: 67,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            const Column(
              children: [
                AutoSizeText(
                  'تطبيق يساعد الطلاب على ',
                  style: TextStyle(fontSize: 32),
                  maxLines: 1,
                  minFontSize: 20,
                  overflow: TextOverflow.ellipsis,
                ),
                AutoSizeText(
                  'تنظيم، متابعة، وتسليم مشاريعهم',
                  style: TextStyle(fontSize: 32),
                  maxLines: 1,
                  minFontSize: 20,
                  overflow: TextOverflow.ellipsis,
                ),
                 AutoSizeText(
                   ' الجامعية بكفاءة وسهولة',
                  style: TextStyle(fontSize: 32),
                  maxLines: 1,
                  minFontSize: 20,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: CustomButton(
                      text: 'تسجيل الدخول',
                      onPressed: () {
                        context.read<WelcomeBloc>().add(LoginTapped());
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: CustomButton(
                      text: 'حساب جديد',
                      onPressed: () {
                        context.read<WelcomeBloc>().add(SignupTapped());
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
