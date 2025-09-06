import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'forget_password_content_event.dart';
part 'forget_password_content_state.dart';

class ForgetPasswordContentBloc
    extends Bloc<ForgetPasswordContentEvent, ForgetPasswordContentState> {
  ForgetPasswordContentBloc() : super(ForgetPasswordContentInitial()) {
    on<BackButtonPressed>((event, emit) {
      emit(ForgetPasswordBackNavigation());
    });
  }
}
