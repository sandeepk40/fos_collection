import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";

part "srp_event.dart";
part "srp_state.dart";

class SrpBloc extends Bloc<SrpEvent, SrpState> {
  SrpBloc() : super(SrpInitial()) {
    on<SrpEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
