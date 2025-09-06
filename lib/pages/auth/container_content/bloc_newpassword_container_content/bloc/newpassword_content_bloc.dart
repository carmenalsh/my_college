import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'newpassword_content_event.dart';
part 'newpassword_content_state.dart';

class NewpasswordContentBloc
    extends Bloc<NewpasswordContentEvent, NewpasswordContentState> {
  NewpasswordContentBloc() : super(NewpasswordContentInitial()) {
    on<BackButtonPressed>((event, emit) {
      emit(NewpasswordBackNavigation());
    });
  }
}
