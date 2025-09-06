import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_login_container_content/bloc/login_content_bloc.dart';

class LoginContent extends StatelessWidget {
  final VoidCallback onBack;

  const LoginContent({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (context) => LoginContentBloc(),
      child: Builder(builder: (context) {
        return BlocListener<LoginContentBloc, LoginContentState>(
          listener: (context, state) {
            if (state is LoginBackNavigation) {
              onBack();
            }
          },
          child: BlocBuilder<LoginContentBloc, LoginContentState>(
              builder: (context, state) {
            return Column(
              key: const ValueKey('login'),
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 9.0),
                      child: Icon(Icons.arrow_back_ios_new_rounded,
                          color: theme.onSurface),
                    ),
                    TextButton(
                      onPressed: () {
                        context
                            .read<LoginContentBloc>()
                            .add(BackButtonPressed());
                      },
                      child: Text('رجوع',
                          style:
                              TextStyle(fontSize: 28, color: theme.onSurface)),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('تسجيل الدخول',
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 40, color: theme.onPrimary)),
                  ],
                ),
                const SizedBox(
                  height: 12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AutoSizeText(
                      '! مرحبا بك مجددا ',
                      style: TextStyle(fontSize: 22, color: theme.onSurface),
                      maxLines: 1,
                      minFontSize: 20,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AutoSizeText(
                      'سجل دخولك لاستكشاف أفضل العروض، وبيع',
                      style: TextStyle(fontSize: 21, color: theme.onSurface),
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
                      ' وشراء الأزياء بكل سهولة و أمان',
                      style: TextStyle(fontSize: 22, color: theme.onSurface),
                      maxLines: 1,
                      minFontSize: 20,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                const SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 6,
                      width: 67,
                      decoration: BoxDecoration(
                        color: theme.onSurface,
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
