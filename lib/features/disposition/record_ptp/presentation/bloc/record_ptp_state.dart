part of "record_ptp_bloc.dart";

class RecordPtpDataState extends Equatable {
  RecordPtpDataState({
    required this.key,
    this.ptpMomState = RecordPtpStateStatus.initial,
    this.recordPtpEntity,
    this.fieldError,
    this.showMessage,
    this.showLoader,
    this.recordPtpMomAlert,
    this.collectPaymentScreenNavigation = false,
  });

  final Key key;
  final RecordPtpStateStatus ptpMomState;
  final RecordPtpEntity? recordPtpEntity;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final String? showMessage;
  final RecordPtpAlert? recordPtpMomAlert;
  final bool collectPaymentScreenNavigation;

  RecordPtpDataState copyWith({
    Key? key,
    RecordPtpEntity? recordPtpEntity,
    PtpMomFieldError? fieldError,
    bool? showLoader,
    String? showMessage,
    RecordPtpAlert? recordPtpMomAlert,
    RecordPtpStateStatus? ptpMomState,
    bool? collectPaymentScreenNavigation,
  }) {
    return RecordPtpDataState(
      key: key ?? this.key,
      ptpMomState: ptpMomState ?? this.ptpMomState,
      recordPtpEntity: recordPtpEntity ?? this.recordPtpEntity,
      fieldError: fieldError?.copyWith() ?? this.fieldError,
      showMessage: showMessage ?? this.showMessage,
      showLoader: showLoader ?? this.showLoader,
      recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
      collectPaymentScreenNavigation: collectPaymentScreenNavigation ?? false,
    );
  }

  @override
  List<Object?> get props => [
        key,
        ptpMomState,
        recordPtpEntity,
        showMessage,
        showLoader,
        recordPtpMomAlert,
        collectPaymentScreenNavigation,
      ];
}
