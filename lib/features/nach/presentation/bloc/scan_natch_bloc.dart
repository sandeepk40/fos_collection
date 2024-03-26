import "dart:async";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:image_picker/image_picker.dart";
import "package:meta/meta.dart";
part "scan_natch_event.dart";
part "scan_natch_state.dart";

class ScanNatchBloc extends Bloc<ScanNatchEvent, ScanNatchState> {
  ScanNatchBloc() : super(ScanNatchState()) {
    on<ScanNatchEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ScanNatchUploadNachEvent>(_setUploadNach);
    on<ScanNatchUploadBankStatementEvent>(_setUploadBankStatement);
    on<ScanNatchDeleteNachEvent>(_onDeleteUploadNach);
    on<ScanNatchDeleteBankStatementEvent>(_onDeleteUploadBankStatement);
  }

  Future<void> _setUploadNach(
      ScanNatchUploadNachEvent event, Emitter<ScanNatchState> emit) async {
    emit(state.copyWith(selectedNachFormFile: event.selectedNachFormFile));
  }

  Future<void> _setUploadBankStatement(ScanNatchUploadBankStatementEvent event,
      Emitter<ScanNatchState> emit) async {
    emit(state.copyWith(
        selectedBankStatementFile: event.selectedBankStatementFile));
  }

  FutureOr<void> _onDeleteUploadNach(
      ScanNatchDeleteNachEvent event, Emitter<ScanNatchState> emit) {
    emit(state.copyWith(selectedNachFormFile: []));
  }

  FutureOr<void> _onDeleteUploadBankStatement(
      ScanNatchDeleteBankStatementEvent event, Emitter<ScanNatchState> emit) {
    emit(state.copyWith(selectedBankStatementFile: []));
  }
}
