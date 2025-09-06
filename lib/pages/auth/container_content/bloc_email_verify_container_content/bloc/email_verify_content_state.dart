part of 'email_verify_content_bloc.dart';

@immutable
sealed class EmailVerifyContentState {}

final class EmailVerifyContentInitial extends EmailVerifyContentState {}

final class EmailVerifyBackNavigation extends EmailVerifyContentState {}