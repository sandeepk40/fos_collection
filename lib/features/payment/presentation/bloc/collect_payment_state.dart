part of "collect_payment_bloc.dart";

class CollectPaymentDataState {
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
  final List<RestrictionType>? restriction;
  final RecordPtpStateStatus? ptpMomState;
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
      List<RestrictionType>? restriction}) {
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
        listCollectionPaymentFieldError: listCollectionPaymentFieldError);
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
      this.isSubmitEnable = false});

  // @override
  // List<Object?> get props => [
  //       key,
  //       paymentEntity,
  //       listCollectionPaymentFieldError,
  //       showLoader,
  //       showInfoView,
  //       showDynamicQrCode,
  //       succesAlert,
  //       showClusterLimitError,
  //       allowedAmount,
  //       showLoader,
  //       showMessage,
  //       restriction,
  //       ptpMomState,
  //     ];
}
