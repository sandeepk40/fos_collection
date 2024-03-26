part of "disposition_history_details_bloc.dart";

enum DispositionHistoryDetailsStatus {
  loading,
  ptpMomHistoryDetailsSuccess,
  ptpMomHistoryDetailsFailure,
  noInternet
}

class DispositionHistoryDetailsDataState extends Equatable {
  DispositionHistoryDetailsDataState copyWith({
    Key? key,
    String? errorMessage,
    final DispositionHistoryDetailsStatus? ptpMomHistoryDetailsStatus,
    final DispositionHistoryDetailsEntity? ptpMomHistoryDetailsEntity,
  }) {
    return DispositionHistoryDetailsDataState(
      key: key ?? this.key,
      errorMessage: errorMessage ?? this.errorMessage,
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

  DispositionHistoryDetailsDataState(
      {this.key,
      this.ptpMomHistoryDetailsStatus,
      this.errorMessage,
      this.ptpMomHistoryDetailsEntity});

  @override
  List<Object?> get props => [
        key,
        ptpMomHistoryDetailsStatus,
        errorMessage,
        ptpMomHistoryDetailsEntity
      ];
}
