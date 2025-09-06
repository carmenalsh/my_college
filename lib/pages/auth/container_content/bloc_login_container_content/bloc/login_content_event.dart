part of 'login_content_bloc.dart';

@immutable
sealed class LoginContentEvent {}
 
final class BackButtonPressed extends LoginContentEvent {}