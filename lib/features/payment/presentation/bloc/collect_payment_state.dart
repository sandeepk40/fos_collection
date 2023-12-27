part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentState extends Equatable {
  const CollectPaymentState();
}

class CollectPaymentDataState {
  CollectionPaymentEntity? paymentEntity;
  Key? key;
  bool? isSubmitEnable;
  bool? showLoader;
  bool? showDynamicQrCode;
  bool? succesAlert;
  bool? showInfoView;
  String? showMessage;
  String? receiptNumber;
  ContactNumberEntity? contactNumberEntity;
  List<CollectionPaymentFieldError>? listCollectionPaymentFieldError;

  CollectPaymentDataState copyWith({
    Key? key,
    CollectionPaymentEntity? paymentEntity,
    bool? showLoader,
    String? showMessage,
    bool? succesAlert,
    bool? showInfoView,
    bool? showDynamicQrCode,
    List<CollectionPaymentFieldError>? listCollectionPaymentFieldError,
    bool? isSubmitEnable,
    ContactNumberEntity? contactNumberEntity,
  }) {
    return CollectPaymentDataState(
        key: key,
        paymentEntity: paymentEntity ?? this.paymentEntity,
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        showLoader: showLoader ?? false,
        succesAlert: succesAlert ?? false,
        showInfoView: showInfoView ?? false,
        showDynamicQrCode: showDynamicQrCode ?? false,
        showMessage: showMessage ?? "",
        contactNumberEntity: contactNumberEntity ?? null,
        listCollectionPaymentFieldError: listCollectionPaymentFieldError);
  }

  CollectPaymentDataState(
      {this.key,
      this.paymentEntity,
      this.listCollectionPaymentFieldError,
      this.showLoader = false,
      this.succesAlert = false,
      this.showDynamicQrCode = false,
      this.showMessage = "",
      this.showInfoView = false,
      this.contactNumberEntity,
      this.isSubmitEnable = false});

  @override
  List<Object?> get props => [
        key,
        paymentEntity,
        listCollectionPaymentFieldError,
        showLoader,
        showInfoView,
        showDynamicQrCode,
        succesAlert,
        showLoader,
        showMessage,
        contactNumberEntity
      ];
}
