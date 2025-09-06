part of 'passemail_content_bloc.dart';

@immutable
sealed class PassemailContentEvent {}

final class BackButtonPressed extends PassemailContentEvent {}