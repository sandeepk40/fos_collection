part of "sme_record_ptp_bloc.dart";

final class SmeRecordPtpDataState extends Equatable {
  SmeRecordPtpDataState({
    this.ptpMomState = RecordPtpStateStatus.initial,
    this.recordPtpEntity,
    this.fieldError,
    this.showMessage,
    this.showLoader,
    this.submitButtonEnable,
    this.recordPtpMomAlert,
    this.collectPaymentScreenNavigation = false,
    this.stateCounter = 0,
    this.restriction,
    this.isUnDepositedPayments = false,
    this.unDepositedPaymentsErrMsg,
    this.isAddNumber,
    this.isAddAddress,
    this.userInfoEntity,
    this.isOffline,
    this.key,
  });

  final RecordPtpStateStatus ptpMomState;
  final RecordPtpEntity? recordPtpEntity;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final bool? submitButtonEnable;

  final String? showMessage;
  final SmeRecordPtpAlert? recordPtpMomAlert;
  final bool collectPaymentScreenNavigation;
  final bool isUnDepositedPayments;
  final String? unDepositedPaymentsErrMsg;
  final int? stateCounter;
  final List<RestrictionType>? restriction;
  final bool? isAddNumber;
  UserInfoEntity? userInfoEntity;
  final bool? isAddAddress;
  final bool? isOffline;
  Key? key;

  SmeRecordPtpDataState copyWith(
      {Key? key,
      RecordPtpEntity? recordPtpEntity,
      PtpMomFieldError? fieldError,
      bool? showLoader,
      String? showMessage,
      bool? submitButtonEnable,
      SmeRecordPtpAlert? recordPtpMomAlert,
      RecordPtpStateStatus? ptpMomState,
      bool? collectPaymentScreenNavigation,
      List<RestrictionType>? restriction,
      bool? isUnDepositedPayments,
      String? unDepositedPaymentsErrMsg,
      bool? isAddNumber,
      bool? isAddAddress,
      UserInfoEntity? userInfoEntity,
      bool? isOffline,
      int? stateCounter}) {
    return SmeRecordPtpDataState(
      key: key ?? this.key,
      ptpMomState: ptpMomState ?? this.ptpMomState,
      recordPtpEntity: recordPtpEntity ?? this.recordPtpEntity,
      fieldError: fieldError?.copyWith() ?? this.fieldError,
      showMessage: showMessage ?? this.showMessage,
      submitButtonEnable: submitButtonEnable ?? this.submitButtonEnable,
      showLoader: showLoader ?? this.showLoader,
      recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
      collectPaymentScreenNavigation: collectPaymentScreenNavigation ?? false,
      isUnDepositedPayments: isUnDepositedPayments ?? false,
      unDepositedPaymentsErrMsg:
          unDepositedPaymentsErrMsg ?? this.unDepositedPaymentsErrMsg,
      stateCounter: stateCounter ?? this.stateCounter,
      isAddNumber: isAddNumber ?? this.isAddNumber,
      isAddAddress: isAddAddress ?? this.isAddAddress,
      isOffline: isOffline ?? this.isOffline,
      userInfoEntity: userInfoEntity ?? this.userInfoEntity,
      restriction: restriction ?? null,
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
        isUnDepositedPayments,
        unDepositedPaymentsErrMsg,
        stateCounter,
        restriction,
        isAddNumber,
        isAddAddress,
        isOffline,
        userInfoEntity,
        submitButtonEnable,
        key,
      ];
}
