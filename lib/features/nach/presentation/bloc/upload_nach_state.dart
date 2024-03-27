
import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";

enum UploadNachStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class UploadNachState extends Equatable {
  final List<XFile> selectedBankStatementFile;
  final List<XFile> selectedNachFormFile;

  UploadNachState({
    this.selectedBankStatementFile = const [],
    this.selectedNachFormFile = const [],
  });


  UploadNachState copyWith({
    List<XFile>? selectedBankStatementFile,
    List<XFile>? selectedNachFormFile,
  }) {
    return UploadNachState(
      selectedBankStatementFile: selectedBankStatementFile ??
          this.selectedBankStatementFile,
      selectedNachFormFile: selectedNachFormFile ?? this.selectedNachFormFile,
    );
  }

  @override
  List<Object> get props => [selectedBankStatementFile, selectedNachFormFile,];

}
