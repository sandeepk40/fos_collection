part of "scan_natch_bloc.dart";

sealed class ScanNatchEvent extends Equatable {}

final class ScanNatchInitialEvent extends ScanNatchEvent {
  @override
  List<Object?> get props => [];
}

final class ScanNatchUploadBankStatementEvent extends ScanNatchEvent {
  final List<XFile> selectedBankStatementFile;

  ScanNatchUploadBankStatementEvent(this.selectedBankStatementFile);

  @override
  List<Object?> get props => [selectedBankStatementFile];
}

final class ScanNatchUploadNachEvent extends ScanNatchEvent {
  final List<XFile> selectedNachFormFile;

  ScanNatchUploadNachEvent(this.selectedNachFormFile);

  @override
  List<Object?> get props => [selectedNachFormFile];
}

final class ScanNatchDeleteNachEvent extends ScanNatchEvent {
  @override
  List<Object?> get props => [];
}

final class ScanNatchDeleteBankStatementEvent extends ScanNatchEvent {
  @override
  List<Object?> get props => [];
}
