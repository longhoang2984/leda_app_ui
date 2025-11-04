import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'looking_for_event.dart';
part 'looking_for_state.dart';

class LookingForBloc extends Bloc<LookingForEvent, LookingForState> {
  LookingForBloc() : super(LookingForInitial()) {
    on<LookingForEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
