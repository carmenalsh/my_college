part of 'email_verify_content_bloc.dart';

@immutable
sealed class EmailVerifyContentEvent {}

final class BackButtonPressed extends EmailVerifyContentEvent {}