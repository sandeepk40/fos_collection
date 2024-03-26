import "package:equatable/equatable.dart";
import "dart:async";
import "package:bloc/bloc.dart";
part "more_event.dart";
part "more_state.dart";

class MoreBloc extends Bloc<MoreEvent, MoreDataState> {
  MoreBloc() : super(MoreDataState(moreStatus: MoreStatus.initial)) {
    on<ResetUserInfoEvent>(_onResetUserInfo);
  }
  FutureOr<void> _onResetUserInfo(
      ResetUserInfoEvent event, Emitter<MoreDataState> emit) async {
    //TODO
  }
}
