part of 'login_content_bloc.dart';

@immutable
sealed class LoginContentState {}

final class LoginContentInitial extends LoginContentState {}

final class LoginBackNavigation extends LoginContentState {}