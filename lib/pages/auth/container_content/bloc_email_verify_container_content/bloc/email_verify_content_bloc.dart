import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'email_verify_content_event.dart';
part 'email_verify_content_state.dart';

class EmailVerifyContentBloc
    extends Bloc<EmailVerifyContentEvent, EmailVerifyContentState> {
  EmailVerifyContentBloc() : super(EmailVerifyContentInitial()) {
    on<BackButtonPressed>((event, emit) {
      emit(EmailVerifyBackNavigation());
    });
  }
}
