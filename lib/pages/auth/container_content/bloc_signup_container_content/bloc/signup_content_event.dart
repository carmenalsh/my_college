part of 'signup_content_bloc.dart';

@immutable
sealed class SignupContentEvent {}

final class BackButtonPressed extends SignupContentEvent {}