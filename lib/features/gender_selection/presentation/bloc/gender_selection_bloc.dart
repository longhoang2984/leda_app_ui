import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'gender_selection_event.dart';
part 'gender_selection_state.dart';

class GenderSelectionBloc extends Bloc<GenderSelectionEvent, GenderSelectionState> {
  GenderSelectionBloc() : super(GenderSelectionInitial()) {
    on<GenderSelectionEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
