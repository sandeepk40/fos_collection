part of "disposition_history_details_bloc.dart";

enum DispositionHistoryDetailsStatus {
  loading,
  ptpMomHistoryDetailsSuccess,
  ptpMomHistoryDetailsFailure
}

final class DispositionHistoryDetailsDataState extends Equatable {
  DispositionHistoryDetailsDataState copyWith({
    Key? key,
    String? errorMessage,
    bool? showLoader,
    String? attachmentData,
    String? fileName,
    FileType? fileType,
    final DispositionHistoryDetailsStatus? ptpMomHistoryDetailsStatus,
    final DispositionHistoryDetailsEntity? ptpMomHistoryDetailsEntity,
  }) {
    return DispositionHistoryDetailsDataState(
      key: key ?? this.key,
      errorMessage: errorMessage ?? "",
      showLoader: showLoader ?? false,
      attachmentData: attachmentData ?? "",
      fileType: fileType ?? this.fileType,
      fileName: fileName ?? this.fileName,
      ptpMomHistoryDetailsEntity:
          ptpMomHistoryDetailsEntity ?? this.ptpMomHistoryDetailsEntity,
      ptpMomHistoryDetailsStatus:
          ptpMomHistoryDetailsStatus ?? this.ptpMomHistoryDetailsStatus,
    );
  }

  final DispositionHistoryDetailsStatus? ptpMomHistoryDetailsStatus;
  final DispositionHistoryDetailsEntity? ptpMomHistoryDetailsEntity;
  final Key? key;
  final String? errorMessage;
  final bool? showLoader;
  final String? attachmentData;
  final String? fileName;
  final FileType? fileType;

  DispositionHistoryDetailsDataState(
      {this.key,
      this.ptpMomHistoryDetailsStatus,
      this.errorMessage,
      this.attachmentData,
      this.fileType,
      this.fileName,
      this.showLoader,
      this.ptpMomHistoryDetailsEntity});

  @override
  List<Object?> get props => [
        key,
        ptpMomHistoryDetailsStatus,
        errorMessage,
        attachmentData,
        showLoader,
        fileType,
        fileName,
        ptpMomHistoryDetailsEntity
      ];
}
