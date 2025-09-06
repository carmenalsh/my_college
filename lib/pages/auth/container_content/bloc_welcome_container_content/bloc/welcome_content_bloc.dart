import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/bloc/welcome_content_event.dart';
import 'package:my_college/pages/auth/container_content/bloc_welcome_container_content/bloc/welcome_content_state.dart';


class WelcomeBloc extends Bloc<WelcomeEvent, WelcomeState> {
  WelcomeBloc() : super(WelcomeInitial()) {
    on<LoginTapped>((event, emit) => emit(NavigateToLogin()));
    on<SignupTapped>((event, emit) => emit(NavigateToSignup()));
  }
}
