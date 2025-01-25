part of "collect_payment_bloc.dart";

final class CollectPaymentDataState {
  CollectionPaymentEntity? paymentEntity;
  Key? key;
  bool? isSubmitEnable;
  bool? showLoader;
  bool? showDynamicQrCode;
  bool? succesAlert;
  bool? showClusterLimitError;
  String? allowedAmount;
  bool? showInfoView;
  bool? addContact;
  String? showMessage;
  String? receiptNumber;
  ContactNumberEntity? contactNumberEntity;
  List<CollectionPaymentFieldError>? listCollectionPaymentFieldError;
  UserInfoEntity? userInfoEntity;
  final List<RestrictionType>? restriction;
  final RecordPtpStateStatus? ptpMomState;
  final SourceOfFundEntity? sourceOfFundEntity;
 
  CollectPaymentDataState copyWith(
      {Key? key,
      CollectionPaymentEntity? paymentEntity,
      bool? showLoader,
      String? showMessage,
      bool? succesAlert,
      bool? showClusterLimitError,
      String? allowedAmount,
      bool? showInfoView,
      bool? addContact,
      bool? showDynamicQrCode,
      List<CollectionPaymentFieldError>? listCollectionPaymentFieldError,
      bool? isSubmitEnable,
      ContactNumberEntity? contactNumberEntity,
      RecordPtpStateStatus? ptpMomState,
      UserInfoEntity? userInfoEntity,
      List<RestrictionType>? restriction,
      SourceOfFundEntity? sourceOfFundEntity,
      }) {
    return CollectPaymentDataState(
        key: key ?? this.key,
        paymentEntity: paymentEntity ?? this.paymentEntity,
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        showLoader: showLoader ?? false,
        succesAlert: succesAlert ?? null,
        showClusterLimitError: showClusterLimitError ?? null,
        allowedAmount: allowedAmount ?? null,
        showInfoView: showInfoView ?? false,
        addContact: addContact ?? this.addContact,
        showDynamicQrCode: showDynamicQrCode ?? false,
        showMessage: showMessage ?? "",
        ptpMomState: ptpMomState ?? this.ptpMomState,
        restriction: restriction ?? null,
        listCollectionPaymentFieldError: listCollectionPaymentFieldError,
        userInfoEntity: userInfoEntity ?? this.userInfoEntity,
        sourceOfFundEntity: sourceOfFundEntity ?? this.sourceOfFundEntity,
      );
  }

  CollectPaymentDataState(
      {this.key,
      this.paymentEntity,
      this.listCollectionPaymentFieldError,
      this.showLoader = false,
      this.succesAlert,
      this.showClusterLimitError,
      this.allowedAmount,
      this.showDynamicQrCode = false,
      this.showMessage = "",
      this.showInfoView = false,
      this.addContact = false,
      this.ptpMomState = RecordPtpStateStatus.initial,
      this.restriction,
      this.userInfoEntity,
      this.isSubmitEnable = false,
      this.sourceOfFundEntity,
    });
}
