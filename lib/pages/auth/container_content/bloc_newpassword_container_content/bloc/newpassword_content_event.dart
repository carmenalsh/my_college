part of 'newpassword_content_bloc.dart';

@immutable
sealed class NewpasswordContentEvent {}

final class BackButtonPressed extends NewpasswordContentEvent {}