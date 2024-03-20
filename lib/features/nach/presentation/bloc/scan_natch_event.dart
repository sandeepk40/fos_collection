part of 'scan_natch_bloc.dart';

@immutable
abstract class ScanNatchEvent extends Equatable {}

class ScanNatchInitialEvent extends ScanNatchEvent {
  @override
  List<Object?> get props => [];
}

class ScanNatchUploadBankStatementEvent extends ScanNatchEvent {
  final List<XFile> selectedBankStatementFile;

  ScanNatchUploadBankStatementEvent(this.selectedBankStatementFile);

  @override
  List<Object?> get props => [selectedBankStatementFile];
}

class ScanNatchUploadNachEvent extends ScanNatchEvent {
  final List<XFile> selectedNachFormFile;

  ScanNatchUploadNachEvent(this.selectedNachFormFile);

  @override
  List<Object?> get props => [selectedNachFormFile];
}

class ScanNatchDeleteNachEvent extends ScanNatchEvent {
  @override
  List<Object?> get props => [];
}

class ScanNatchDeleteBankStatementEvent extends ScanNatchEvent {
  @override
  List<Object?> get props => [];
}
