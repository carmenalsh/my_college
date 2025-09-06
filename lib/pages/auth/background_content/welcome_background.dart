import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_bloc.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_event.dart';
import 'package:my_college/core/theme/app_theme.dart';

class WelcomeBackground extends StatelessWidget {
  const WelcomeBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(top: 24, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                BlocBuilder<ThemeBloc, ThemeData>(
                  builder: (context, state) {
                    return Switch(
                      value: state == AppTheme.darkTheme,
                      onChanged: (newTheme) {
                        context.read<ThemeBloc>().add(ChangeTheme());
                      },
                    );
                  },
                ),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'ج',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      TextSpan(
                        text: 'امعتي',
                        style:
                            Theme.of(context).textTheme.headlineSmall!.copyWith(
                                  color: Theme.of(context)
                                      .textTheme
                                      .headlineMedium!
                                      .color,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Container(
                  width: 27,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SvgPicture.asset(
                    'lib/assets/images/icons/logo.svg',
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 30),
        Container(
          width: 281,
          height: 54,
          decoration: BoxDecoration(
            color: Theme.of(context).iconTheme.color,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '! مرحباً بك',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        BlocBuilder<ThemeBloc, ThemeData>(
          builder: (context, state) {
            return SizedBox(
                child: state == AppTheme.darkTheme
                    ? SvgPicture.asset(
                        'lib/assets/images/dark/college class-amico (1).svg',
                        height: 210,
                        width: 240,
                      )
                    : SvgPicture.asset(
                        'lib/assets/images/light/college class-amico.svg',
                        height: 210,
                        width: 240,
                      ));
          },
        ),
      ],
    );
  }
}
