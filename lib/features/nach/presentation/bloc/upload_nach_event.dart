
import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

@immutable
abstract class UploadNachEvent extends Equatable {}

class UploadNachInitialEvent extends UploadNachEvent {
  @override
  List<Object?> get props => [];
}

class UploadNachUploadBankStatementEvent extends UploadNachEvent {
  final List<XFile> selectedBankStatementFile;

  UploadNachUploadBankStatementEvent(this.selectedBankStatementFile);

  @override
  List<Object?> get props => [selectedBankStatementFile];
}

class UploadNachUploadNachEvent extends UploadNachEvent {
  final List<XFile> selectedNachFormFile;

  UploadNachUploadNachEvent(this.selectedNachFormFile);

  @override
  List<Object?> get props => [selectedNachFormFile];
}

class UploadNachDeleteNachEvent extends UploadNachEvent {
  @override
  List<Object?> get props => [];
}

class UploadNachDeleteBankStatementEvent extends UploadNachEvent {
  @override
  List<Object?> get props => [];
}
