import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_email_verify_container_content/bloc/email_verify_content_bloc.dart';

class EmailVerifyContent extends StatelessWidget {
  final VoidCallback onBack;

  const EmailVerifyContent({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (context) => EmailVerifyContentBloc(),
      child: Builder(builder: (context) {
        return BlocListener<EmailVerifyContentBloc, EmailVerifyContentState>(
          listener: (context, state) {
            if (state is EmailVerifyBackNavigation) {
              onBack();
            }
          },
          child: BlocBuilder<EmailVerifyContentBloc, EmailVerifyContentState>(
              builder: (context, state) {
            return Column(
              key: const ValueKey('email_verify'),
              children: [
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 9.0),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        context
                            .read<EmailVerifyContentBloc>()
                            .add(BackButtonPressed());
                      },
                      child: Text('رجوع',
                          style: TextStyle(
                              fontSize: 28,
                              color: Theme.of(context).colorScheme.onSurface)),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('تأكيد البريد الالكتروني',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontSize: 40,
                            color: Theme.of(context).colorScheme.onPrimary)),
                  ],
                ),
                SizedBox(
                  height: 12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AutoSizeText(
                      'عزيزي المستخدم يرجى منك تأكيد بريدك الالكتروني',
                      style: TextStyle(fontSize: 20, color: theme.onSurface),
                      maxLines: 1,
                      minFontSize: 18,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AutoSizeText(
                      'عن طريق ادخال الرمز المكون من ست ارقام علما',
                      style: TextStyle(fontSize: 20, color: theme.onSurface),
                      maxLines: 1,
                      minFontSize: 18,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AutoSizeText(
                      'انك ستفقد الرمز الخاص بك في حال المغادرة',
                      style: TextStyle(fontSize: 20, color: theme.onSurface),
                      maxLines: 1,
                      minFontSize: 18,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 100,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 6,
                      width: 67,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.onSurface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ],
                )
              ],
            );
          }),
        );
      }),
    );
  }
}
