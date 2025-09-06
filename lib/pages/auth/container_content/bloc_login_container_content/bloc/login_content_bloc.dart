import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'login_content_event.dart';
part 'login_content_state.dart';

class LoginContentBloc extends Bloc<LoginContentEvent, LoginContentState> {
  LoginContentBloc() : super(LoginContentInitial()) {
    on<BackButtonPressed>((event, emit) {
      emit(LoginBackNavigation());
    });
  }
}
