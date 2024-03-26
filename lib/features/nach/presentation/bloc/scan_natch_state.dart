part of "scan_natch_bloc.dart";

enum ScanNatchStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class ScanNatchState extends Equatable {
  final List<XFile> selectedBankStatementFile;
  final List<XFile> selectedNachFormFile;

  ScanNatchState({
    this.selectedBankStatementFile = const [],
    this.selectedNachFormFile = const [],
  });

  ScanNatchState copyWith({
    List<XFile>? selectedBankStatementFile,
    List<XFile>? selectedNachFormFile,
  }) {
    return ScanNatchState(
      selectedBankStatementFile:
          selectedBankStatementFile ?? this.selectedBankStatementFile,
      selectedNachFormFile: selectedNachFormFile ?? this.selectedNachFormFile,
    );
  }

  @override
  List<Object> get props => [
        selectedBankStatementFile,
        selectedNachFormFile,
      ];
}
//
// @immutable
// abstract class ScanNatchState {}
//
// class ScanNatchInitial extends ScanNatchState {}
