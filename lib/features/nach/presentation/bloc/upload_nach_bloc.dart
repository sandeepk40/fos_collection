
import 'dart:async';
import "dart:io";

import 'package:bloc/bloc.dart';
import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";
import "package:fos_collection/features/nach/nach_constants.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_event.dart";
import "package:fos_collection/features/nach/presentation/bloc/upload_nach_state.dart";
import "package:image_picker/image_picker.dart";
import 'package:meta/meta.dart';
import "package:path_provider/path_provider.dart";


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


  Future<void> saveBytesToFile(List<int> bytes, String fileName,
      Emitter<UploadNachState> emit) async {
    try {
      Directory? directory;
      if (Platform.isAndroid) {
        directory = await getDownloadsDirectory();
      } else {
        directory = await getApplicationDocumentsDirectory();
      }
      if (directory != null) {
        String filePath = "${directory.path}/$fileName";
        // Write the bytes to the file
        await File(filePath).writeAsBytes(bytes);
        debugPrint("File saved successfully at: $filePath");
        /*emit(state.copyWith(
            errorMessage: NACHConstants.kBankListSaved,
            status: SelectBankAccountStatus.participateBankListSuccess));*/
      } else {
        /*emit(state.copyWith(
            errorMessage: NACHConstants.kBankListFailed,
            status: SelectBankAccountStatus.participateBankListFailure));*/
      }
    } catch (e) {
      /*emit(state.copyWith(
          errorMessage: NACHConstants.kBankListFailed,
          status: SelectBankAccountStatus.participateBankListFailure));*/
    }
  }
}
