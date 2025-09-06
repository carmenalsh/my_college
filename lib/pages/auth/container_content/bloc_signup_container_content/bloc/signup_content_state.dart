part of 'signup_content_bloc.dart';

@immutable
sealed class SignupContentState {}

final class SignupContentInitial extends SignupContentState {}

final class SignupBackNavigation extends SignupContentState {}