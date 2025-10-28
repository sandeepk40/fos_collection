part of "record_ptp_bloc.dart";

final class RecordPtpDataState extends Equatable {
  RecordPtpDataState(
      {this.ptpMomState = RecordPtpStateStatus.initial,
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
      this.isLmsActive,
      this.isFinnoneActive,
      this.userAccessMessage,
      this.showAcessPopup,
      this.key});

  final RecordPtpStateStatus ptpMomState;
  final RecordPtpEntity? recordPtpEntity;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final bool? submitButtonEnable;

  final String? showMessage;
  final RecordPtpAlert? recordPtpMomAlert;
  final bool collectPaymentScreenNavigation;
  final bool isUnDepositedPayments;
  final String? unDepositedPaymentsErrMsg;
  final int? stateCounter;
  final List<RestrictionType>? restriction;
  final bool? isAddNumber;
  UserInfoEntity? userInfoEntity;
  final bool? isAddAddress;
  final bool? isOffline;
  bool? isLmsActive;
  bool? isFinnoneActive;
  String? userAccessMessage;
  bool? showAcessPopup;

  Key? key;

  RecordPtpDataState copyWith({
    Key? key,
    RecordPtpEntity? recordPtpEntity,
    PtpMomFieldError? fieldError,
    bool? showLoader,
    String? showMessage,
    bool? submitButtonEnable,
    RecordPtpAlert? recordPtpMomAlert,
    RecordPtpStateStatus? ptpMomState,
    bool? collectPaymentScreenNavigation,
    List<RestrictionType>? restriction,
    bool? isUnDepositedPayments,
    String? unDepositedPaymentsErrMsg,
    bool? isAddNumber,
    bool? isAddAddress,
    UserInfoEntity? userInfoEntity,
    bool? isOffline,
    int? stateCounter,
    bool? isLmsActive,
    bool? isFinnoneActive,
    String? userAccessMessage,
    bool? showAccessPopup,
  }) {
    return RecordPtpDataState(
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
      isLmsActive: isLmsActive ?? true,
      isFinnoneActive: isFinnoneActive ?? true,
      userAccessMessage: userAccessMessage ?? "",
      showAcessPopup: showAccessPopup ?? false,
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
        isLmsActive,
        isFinnoneActive,
        userAccessMessage,
        showAcessPopup,
        key,
      ];
}
