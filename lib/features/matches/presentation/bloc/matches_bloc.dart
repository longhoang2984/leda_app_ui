import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'matches_event.dart';
part 'matches_state.dart';

class MatchesBloc extends Bloc<MatchesEvent, MatchesState> {
  MatchesBloc() : super(MatchesInitial()) {
    on<MatchesEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
