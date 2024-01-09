part of "record_ptp_bloc.dart";

class RecordPtpDataState extends Equatable {
  RecordPtpDataState(
      {this.ptpMomState = RecordPtpStateStatus.initial,
      this.recordPtpEntity,
      this.fieldError,
      this.showMessage,
      this.showLoader,
      this.recordPtpMomAlert,
      this.collectPaymentScreenNavigation = false,
      this.stateCounter = 0,
      this.restriction});

  final RecordPtpStateStatus ptpMomState;
  final RecordPtpEntity? recordPtpEntity;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final String? showMessage;
  final RecordPtpAlert? recordPtpMomAlert;
  final bool collectPaymentScreenNavigation;
  final int? stateCounter;
  final List<RestrictionType>? restriction;

  RecordPtpDataState copyWith(
      {Key? key,
      RecordPtpEntity? recordPtpEntity,
      PtpMomFieldError? fieldError,
      bool? showLoader,
      String? showMessage,
      RecordPtpAlert? recordPtpMomAlert,
      RecordPtpStateStatus? ptpMomState,
      bool? collectPaymentScreenNavigation,
      int? stateCounter,
      List<RestrictionType>? restriction}) {
    return RecordPtpDataState(
      ptpMomState: ptpMomState ?? this.ptpMomState,
      recordPtpEntity: recordPtpEntity ?? this.recordPtpEntity,
      fieldError: fieldError?.copyWith() ?? this.fieldError,
      showMessage: showMessage ?? this.showMessage,
      showLoader: showLoader ?? this.showLoader,
      recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
      collectPaymentScreenNavigation: collectPaymentScreenNavigation ?? false,
      stateCounter: stateCounter ?? this.stateCounter,
      restriction: restriction ?? this.restriction,
    );
  }

  @override
  List<Object?> get props => [
        ptpMomState,
        recordPtpEntity,
        showMessage,
        showLoader,
        recordPtpMomAlert,
        collectPaymentScreenNavigation,
        stateCounter,
        restriction
      ];
}
