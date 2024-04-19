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
      this.restriction,
      this.isUnDepositedPayments = false,
      this.unDepositedPaymentsErrMsg,
      this.key,
      this.linkedLoanCount});

  final RecordPtpStateStatus ptpMomState;
  final RecordPtpEntity? recordPtpEntity;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final String? showMessage;
  final RecordPtpAlert? recordPtpMomAlert;
  final bool collectPaymentScreenNavigation;
  final bool isUnDepositedPayments;
  final String? unDepositedPaymentsErrMsg;
  final int? stateCounter;
  final int? linkedLoanCount;
  final List<RestrictionType>? restriction;
  Key? key;

  RecordPtpDataState copyWith(
      {Key? key,
      RecordPtpEntity? recordPtpEntity,
      PtpMomFieldError? fieldError,
      bool? showLoader,
      String? showMessage,
      RecordPtpAlert? recordPtpMomAlert,
      RecordPtpStateStatus? ptpMomState,
      bool? collectPaymentScreenNavigation,
      List<RestrictionType>? restriction,
      bool? isUnDepositedPayments,
      String? unDepositedPaymentsErrMsg,
      int? stateCounter,
      int? linkedLoanCount}) {
    return RecordPtpDataState(
        key: key ?? this.key,
        ptpMomState: ptpMomState ?? this.ptpMomState,
        recordPtpEntity: recordPtpEntity ?? this.recordPtpEntity,
        fieldError: fieldError?.copyWith() ?? this.fieldError,
        showMessage: showMessage ?? this.showMessage,
        showLoader: showLoader ?? this.showLoader,
        recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
        collectPaymentScreenNavigation: collectPaymentScreenNavigation ?? false,
        isUnDepositedPayments: isUnDepositedPayments ?? false,
        unDepositedPaymentsErrMsg:
            unDepositedPaymentsErrMsg ?? this.unDepositedPaymentsErrMsg,
        stateCounter: stateCounter ?? this.stateCounter,
        restriction: restriction ?? null,
        linkedLoanCount: linkedLoanCount);
  }

  @override
  List<Object?> get props => [
        ptpMomState,
        recordPtpEntity,
        showMessage,
        showLoader,
        recordPtpMomAlert,
        collectPaymentScreenNavigation,
        isUnDepositedPayments,
        unDepositedPaymentsErrMsg,
        stateCounter,
        restriction,
        key,
        linkedLoanCount
      ];
}
