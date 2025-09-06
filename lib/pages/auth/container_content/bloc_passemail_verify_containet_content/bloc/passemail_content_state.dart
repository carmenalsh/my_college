part of 'passemail_content_bloc.dart';

@immutable
sealed class PassemailContentState {}

final class PassemailContentInitial extends PassemailContentState {}

final class PassemailBackNavigation extends PassemailContentState {}