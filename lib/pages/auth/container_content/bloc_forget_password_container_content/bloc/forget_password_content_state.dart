part of 'forget_password_content_bloc.dart';

@immutable
sealed class ForgetPasswordContentState {}

final class ForgetPasswordContentInitial extends ForgetPasswordContentState {}

final class ForgetPasswordBackNavigation extends ForgetPasswordContentState {}