import "dart:async";
import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:meta/meta.dart";
import '../../../../../core/collection_enums.dart';
import '../../../../../core/utils/file_handler/file_handler.dart';
import '../../../../../core/utils/file_handler/file_system.dart';

part 'attachments_event.dart';

part 'attachments_state.dart';

class AttachmentsBloc extends Bloc<AttachmentsEvent, AttachmentsDataState> {
  late FileHandler? _fileHandler;
  late String createdFilePath;

  AttachmentsBloc({FileHandler? fileHandler}) : super(AttachmentsDataState()) {
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
    on<CreateFileEvent>(_createFileEvent);
    on<DeletFileEvent>(_deleteFileEvent);
  }

  FutureOr<void> _deleteFileEvent(
      DeletFileEvent event, Emitter<AttachmentsDataState> emit) async {
    await _fileHandler
        ?.deleteFileBase64(filePath: state.filePath ?? "")
        .then((value) {});
  }

  FutureOr<void> _createFileEvent(
      CreateFileEvent event, Emitter<AttachmentsDataState> emit) async {
    await _fileHandler
        ?.createFileBase64(event.base64Data, event.fileType)
        .then((pdfFile) {
      emit(state.copyWith(
          filename: event.fileName,
          byteArray: event.byteData,
          status: AttachmentsDataStateStatus.fileCreated,
          filePath: pdfFile?.path ?? ""));
    });
  }
}
