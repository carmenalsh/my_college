import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'passemail_content_event.dart';
part 'passemail_content_state.dart';

class PassemailContentBloc
    extends Bloc<PassemailContentEvent, PassemailContentState> {
  PassemailContentBloc() : super(PassemailContentInitial()) {
    on<BackButtonPressed>((event, emit) {
      emit(PassemailBackNavigation());
    });
  }
}
