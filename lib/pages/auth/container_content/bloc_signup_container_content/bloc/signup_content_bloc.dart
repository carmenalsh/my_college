import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'signup_content_event.dart';
part 'signup_content_state.dart';

class SignupContentBloc extends Bloc<SignupContentEvent, SignupContentState> {
  SignupContentBloc() : super(SignupContentInitial()) {
    on<BackButtonPressed>((event, emit) {
      emit(SignupBackNavigation());
    });
  }
}
