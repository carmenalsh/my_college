part of 'newpassword_content_bloc.dart';

@immutable
sealed class NewpasswordContentState {}

final class NewpasswordContentInitial extends NewpasswordContentState {}

final class NewpasswordBackNavigation extends NewpasswordContentState {}