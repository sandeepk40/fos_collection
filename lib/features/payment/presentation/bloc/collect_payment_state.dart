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
  final List<RestrictionType>? restriction;
  final RecordPtpStateStatus? ptpMomState;
  CollectPaymentDataState copyWith(
      {Key? key,
      CollectionPaymentEntity? paymentEntity,
      bool? showLoader,
      String? showMessage,
      bool? succesAlert,
      bool? showInfoView,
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
        succesAlert: succesAlert ?? false,
        showInfoView: showInfoView ?? false,
        showDynamicQrCode: showDynamicQrCode ?? false,
        showMessage: showMessage ?? "",
        contactNumberEntity: contactNumberEntity ?? null,
        listCollectionPaymentFieldError: listCollectionPaymentFieldError,
        ptpMomState: ptpMomState ?? this.ptpMomState,
        restriction: restriction ?? null);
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
      this.isSubmitEnable = false,
      this.ptpMomState = RecordPtpStateStatus.initial,
      this.restriction});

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
        contactNumberEntity,
        restriction,
        ptpMomState,
      ];
}
