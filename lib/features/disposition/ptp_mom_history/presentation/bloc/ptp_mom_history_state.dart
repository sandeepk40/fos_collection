part of 'ptp_mom_history_bloc.dart';

enum PtpMomHistoryStatus {
  initial,
  loading,
  ptpMomHistorySuccess,
  ptpMomHistoryFailure,
  ptpMomHistoryNotfound,
  noInternet,
  none,
}

class PtpMomHistoryDataState extends Equatable {
  PtpMomHistoryDataState copyWith(
      {Key? key,
      final PtpMomHistoryStatus? ptpMomHistoryStatus,
      final PtpMomHistoryDataEntity? ptpMomHistoryDataEntity,
      final String? errorMessage,
      final bool? isSearched,
      final String? hpaNumber}) {
    return PtpMomHistoryDataState(
      key: key ?? this.key,
      ptpMomHistoryStatus: ptpMomHistoryStatus ?? this.ptpMomHistoryStatus,
      ptpMomHistoryDataEntity:
          ptpMomHistoryDataEntity ?? this.ptpMomHistoryDataEntity,
      errorMessage: errorMessage ?? this.errorMessage,
      hpaNumber: hpaNumber ?? this.hpaNumber,
      isSearched: isSearched ?? this.isSearched,
    );
  }

  final PtpMomHistoryStatus? ptpMomHistoryStatus;
  final Key? key;
  final String? errorMessage;
  final String hpaNumber;
  final bool isSearched;
  final PtpMomHistoryDataEntity? ptpMomHistoryDataEntity;

  const PtpMomHistoryDataState(
      {this.ptpMomHistoryStatus,
      this.key,
      this.ptpMomHistoryDataEntity,
      this.hpaNumber = "",
      this.isSearched = false,
      this.errorMessage});

  @override
  List<Object?> get props => [
        key,
        ptpMomHistoryStatus,
        errorMessage,
        ptpMomHistoryDataEntity,
        hpaNumber,
        isSearched
      ];
}
