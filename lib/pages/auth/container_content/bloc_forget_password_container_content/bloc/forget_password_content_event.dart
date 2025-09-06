part of 'forget_password_content_bloc.dart';

@immutable
sealed class ForgetPasswordContentEvent {}

final class BackButtonPressed extends ForgetPasswordContentEvent {}