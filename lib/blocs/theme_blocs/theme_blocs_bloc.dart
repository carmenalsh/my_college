import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_event.dart';
import 'package:my_college/core/config/di.dart';
import 'package:my_college/core/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeData> {
  ThemeBloc() : super(AppTheme.lightTheme) {
    on<InitTheme>((event, emit) {
      bool isDark = getIt.get<SharedPreferences>().getBool('is_dark') ?? false;
      emit(
        isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
      );
      // sl.get<SharedPreferences>().setBool('is_dark', isDark);
    });
    on<ChangeTheme>(
      (event, emit) {
        // bool isDark = sl.get<SharedPreferences>().getBool('is_dark')!;
        bool isDark = state == AppTheme.darkTheme;
        emit(isDark ? AppTheme.lightTheme : AppTheme.darkTheme);
        getIt.get<SharedPreferences>().setBool('is_dark', !isDark);
      },
    );
  }
}
