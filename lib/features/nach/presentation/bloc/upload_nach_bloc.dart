import "dart:async";
import "package:bloc/bloc.dart";
import "upload_nach_event.dart";
import "upload_nach_state.dart";

class UploadNachBloc extends Bloc<UploadNachEvent, UploadNachState> {
  UploadNachBloc() : super(UploadNachState()) {
    on<UploadNachEvent>((event, emit) {});

    on<UploadNachUploadNachEvent>(_setUploadNach);
    on<UploadNachUploadBankStatementEvent>(_setUploadBankStatement);
    on<UploadNachDeleteNachEvent>(_onDeleteUploadNach);
    on<UploadNachDeleteBankStatementEvent>(_onDeleteUploadBankStatement);
  }

  Future<void> _setUploadNach(
      UploadNachUploadNachEvent event, Emitter<UploadNachState> emit) async {
    emit(state.copyWith(selectedNachFormFile: event.selectedNachFormFile));
  }

  Future<void> _setUploadBankStatement(UploadNachUploadBankStatementEvent event,
      Emitter<UploadNachState> emit) async {
    emit(state.copyWith(
        selectedBankStatementFile: event.selectedBankStatementFile));
  }

  FutureOr<void> _onDeleteUploadNach(
      UploadNachDeleteNachEvent event, Emitter<UploadNachState> emit) {
    emit(state.copyWith(selectedNachFormFile: []));
  }

  FutureOr<void> _onDeleteUploadBankStatement(
      UploadNachDeleteBankStatementEvent event, Emitter<UploadNachState> emit) {
    emit(state.copyWith(selectedBankStatementFile: []));
  }
}
