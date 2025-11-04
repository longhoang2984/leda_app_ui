import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'select_interests_event.dart';
part 'select_interests_state.dart';

class SelectInterestsBloc extends Bloc<SelectInterestsEvent, SelectInterestsState> {
  SelectInterestsBloc() : super(SelectInterestsInitial()) {
    on<SelectInterestsEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
