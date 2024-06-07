part of "account_details_bloc.dart";

@immutable
abstract class AccountDetailsEvent extends Equatable {
  const AccountDetailsEvent();

  @override
  List<Object> get props => [];
}

class PrintDataEvent extends AccountDetailsEvent {
  final String printerName;
  final String printerId;
  final PaymentHistoryItemEntity itemEntity;
  final PaymentHistoryEntity historyEntity;

  const PrintDataEvent(
      {required this.printerName,
      required this.printerId,
      required this.historyEntity,
      required this.itemEntity});
}

class GetAccountDetailsEvent extends AccountDetailsEvent {
  final AccountDetailsRequestModel accountDetailsRequestModel;
  final List<ContactNumberEntity>? listContactNumbers;
  final String? customerEmail;
  final bool? legalInitiated;
  final bool? paymentHistoryExpand;

  const GetAccountDetailsEvent({
    required this.accountDetailsRequestModel,
    this.listContactNumbers,
    this.customerEmail,
    this.legalInitiated,
    this.paymentHistoryExpand
  });
}

class GetBatteryLevelAccDetailsEvent extends AccountDetailsEvent {}

class noContactDetailsPresent extends AccountDetailsEvent {
  const noContactDetailsPresent();
}

class AccountAccordionExpandEvent extends AccountDetailsEvent {
  final bool isExpanded;
  final int accordionIndex;
  final AccAccordionType accordionType;

  const AccountAccordionExpandEvent(
      {required this.isExpanded,
      required this.accordionIndex,
      required this.accordionType});
}

class GetSOAPdfEvent extends AccountDetailsEvent {
  const GetSOAPdfEvent();
}

class ContactApplicationClickEvent extends AccountDetailsEvent {
  final ContactActionItemType? contactActionItemType;
  final List<ContactNumberEntity> contactList;
  final String hpaNumber;

  ContactApplicationClickEvent(
      {required this.contactActionItemType,
      required this.contactList,
      required this.hpaNumber});
}

class GetStatCardClickEvent extends AccountDetailsEvent {
  final String hpaNumber;

  GetStatCardClickEvent({
    required this.hpaNumber,
  });
}

class ResendReceiptEvent extends AccountDetailsEvent {
  final PaymentHistoryItemEntity paymentHistoryItemEntity;

  const ResendReceiptEvent({required this.paymentHistoryItemEntity});
}

class LaunchContactApplicationClickEvent extends AccountDetailsEvent {
  final ContactActionItemType? contactActionItemType;
  final ContactNumberEntity? contactNumberEntity;

  const LaunchContactApplicationClickEvent(
      {this.contactActionItemType, this.contactNumberEntity});
}

class GetLatLongEvent extends AccountDetailsEvent {
  final String address;

  const GetLatLongEvent({required this.address});
}

class PrintReceiptEvent extends AccountDetailsEvent {
  final String hpa;
  final String receiptNo;
  final String amount;
  final String mode;
  final String mobileNumber;

  const PrintReceiptEvent({
    required this.amount,
    required this.hpa,
    required this.receiptNo,
    required this.mode,
    required this.mobileNumber,
  });
}

class GetLegalHistoryEvent extends AccountDetailsEvent {
  final DocSubTypes docSubTypes;

  const GetLegalHistoryEvent({required this.docSubTypes});
}

class PennyDropEvent extends AccountDetailsEvent {
  final PaymentHistoryEntity? paymentHistoryEntity;
  final int? count;
  final bool isTryAgain;

  const PennyDropEvent(
      {required this.paymentHistoryEntity,
      this.count,
      this.isTryAgain = false});
}

class ViewMoreOrLessEvent extends AccountDetailsEvent {
  final bool? isAlertListExpanded;

  const ViewMoreOrLessEvent({this.isAlertListExpanded});
}

class ResetStateEvent extends AccountDetailsEvent {
  const ResetStateEvent();
}
