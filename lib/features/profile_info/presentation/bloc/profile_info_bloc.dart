import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'profile_info_event.dart';
part 'profile_info_state.dart';

class ProfileInfoBloc extends Bloc<ProfileInfoEvent, ProfileInfoState> {
  ProfileInfoBloc() : super(ProfileInfoInitial()) {
    on<ProfileInfoEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
