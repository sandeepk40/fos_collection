part of "record_ptp_bloc.dart";

class RecordPtpDataState extends Equatable {
  RecordPtpDataState(
      {this.ptpMomState = RecordPtpStateStatus.initial,
      this.recordPtpEntity,
      this.unDepositedPaymentsListEntity,
      this.fieldError,
      this.showMessage,
      this.showLoader,
      this.recordPtpMomAlert,
      this.collectPaymentScreenNavigation = false,
      this.isUnDepositedPayments = false,
      this.unDepositedPaymentsErrMsg,
      this.stateCounter = 0});

  final RecordPtpStateStatus ptpMomState;
  final RecordPtpEntity? recordPtpEntity;
  final List<UnDepositedPaymentsEntity>? unDepositedPaymentsListEntity;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final String? showMessage;
  final RecordPtpAlert? recordPtpMomAlert;
  final bool collectPaymentScreenNavigation;
  final bool isUnDepositedPayments;
  final String? unDepositedPaymentsErrMsg;
  final int? stateCounter;

  RecordPtpDataState copyWith(
      {Key? key,
      RecordPtpEntity? recordPtpEntity,
      List<UnDepositedPaymentsEntity>? unDepositedPaymentsListEntity,
      PtpMomFieldError? fieldError,
      bool? showLoader,
      String? showMessage,
      RecordPtpAlert? recordPtpMomAlert,
      RecordPtpStateStatus? ptpMomState,
      bool? collectPaymentScreenNavigation,
      bool? isUnDepositedPayments,
      String? unDepositedPaymentsErrMsg,
      int? stateCounter}) {
    return RecordPtpDataState(
        ptpMomState: ptpMomState ?? this.ptpMomState,
        recordPtpEntity: recordPtpEntity ?? this.recordPtpEntity,
        unDepositedPaymentsListEntity:
            unDepositedPaymentsListEntity ?? this.unDepositedPaymentsListEntity,
        fieldError: fieldError?.copyWith() ?? this.fieldError,
        showMessage: showMessage ?? this.showMessage,
        showLoader: showLoader ?? this.showLoader,
        recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
        collectPaymentScreenNavigation: collectPaymentScreenNavigation ?? false,
        isUnDepositedPayments: isUnDepositedPayments ?? false,
        unDepositedPaymentsErrMsg:
            unDepositedPaymentsErrMsg ?? this.unDepositedPaymentsErrMsg,
        stateCounter: stateCounter ?? this.stateCounter);
  }

  @override
  List<Object?> get props => [
        ptpMomState,
        recordPtpEntity,
        unDepositedPaymentsListEntity,
        showMessage,
        showLoader,
        recordPtpMomAlert,
        collectPaymentScreenNavigation,
        isUnDepositedPayments,
        unDepositedPaymentsErrMsg,
        stateCounter,
      ];
}
