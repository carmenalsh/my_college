import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_signup_container_content/bloc/signup_content_bloc.dart';

class SignupContent extends StatelessWidget {
  final VoidCallback onBack;

  const SignupContent({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;
    return BlocProvider(
      create: (context) => SignupContentBloc(),
      child: Builder(builder: (context) {
        return BlocListener<SignupContentBloc, SignupContentState>(
          listener: (context, state) {
            if (state is SignupBackNavigation) {
              onBack();
            }
          },
          child: BlocBuilder<SignupContentBloc, SignupContentState>(
              builder: (context, state) {
            return Column(
              key: const ValueKey('signup'),
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 9.0),
                      child: Icon(Icons.arrow_back_ios_new_rounded,
                          color: Theme.of(context).colorScheme.onSurface),
                    ),
                    TextButton(
                      onPressed: () {
                        context
                            .read<SignupContentBloc>()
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
                    Expanded(
                      child: Text('إنشاء حساب',
                          textAlign: TextAlign.right,
                          style: TextStyle(
                              fontSize: 40,
                              color: Theme.of(context).colorScheme.onPrimary)),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 12,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AutoSizeText(
                      'انضم إلينا وابدأ رحلتك في بيع وشراء الأزياء بكل ',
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
                      'سهولة أنشئ حسابك الآن واستمتع بتجربة تسوق ',
                      style: TextStyle(fontSize: 20, color: theme.onSurface),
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
                      'آمنة ومميزة',
                      style: TextStyle(fontSize: 20, color: theme.onSurface),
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
