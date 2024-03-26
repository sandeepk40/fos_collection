
import 'dart:async';

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_event.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_state.dart";
import "package:image_picker/image_picker.dart";
import 'package:meta/meta.dart';


class UploadNachBloc extends Bloc<UploadNachEvent, UploadNachState> {
  UploadNachBloc() : super(UploadNachState()) {
    on<UploadNachEvent>((event, emit) {
    });

    on<UploadNachUploadNachEvent>(_setUploadNach);
    on<UploadNachUploadBankStatementEvent>(_setUploadBankStatement);
    on<UploadNachDeleteNachEvent>(_onDeleteUploadNach);
    on<UploadNachDeleteBankStatementEvent>(_onDeleteUploadBankStatement);
  }


  Future<void> _setUploadNach(
      UploadNachUploadNachEvent event, Emitter<UploadNachState> emit) async {
    emit(state.copyWith(selectedNachFormFile: event.selectedNachFormFile));
  }

  Future<void> _setUploadBankStatement(
      UploadNachUploadBankStatementEvent event, Emitter<UploadNachState> emit) async {
    emit(state.copyWith(selectedBankStatementFile: event.selectedBankStatementFile));

  }


  FutureOr<void> _onDeleteUploadNach(UploadNachDeleteNachEvent event, Emitter<UploadNachState> emit) {
    emit(state.copyWith(selectedNachFormFile: []));
  }

  FutureOr<void> _onDeleteUploadBankStatement(UploadNachDeleteBankStatementEvent event, Emitter<UploadNachState> emit) {
    emit(state.copyWith(selectedBankStatementFile: []));
  }
}
