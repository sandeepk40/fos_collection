part of "account_details_bloc.dart";

sealed class AccountDetailsEvent extends Equatable {
  const AccountDetailsEvent();
  @override
  List<Object> get props => [];
}

final class PrintDataEvent extends AccountDetailsEvent {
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

final class GetAccountDetailsEvent extends AccountDetailsEvent {
  final AccountDetailsRequestModel accountDetailsRequestModel;
  final List<ContactNumberEntity>? listContactNumbers;
  final String? customerEmail;
  final bool? legalInitiated;
  final bool? paymentHistoryExpand;

  const GetAccountDetailsEvent(
      {required this.accountDetailsRequestModel,
      this.listContactNumbers,
      this.customerEmail,
      this.legalInitiated,
      this.paymentHistoryExpand});
}

final class GetBatteryLevelAccDetailsEvent extends AccountDetailsEvent {}

final class noContactDetailsPresent extends AccountDetailsEvent {
  const noContactDetailsPresent();
}

final class AccountAccordionExpandEvent extends AccountDetailsEvent {
  final bool isExpanded;
  final int accordionIndex;
  final AccAccordionType accordionType;

  const AccountAccordionExpandEvent(
      {required this.isExpanded,
      required this.accordionIndex,
      required this.accordionType});
}

final class GetSOAPdfEvent extends AccountDetailsEvent {
  const GetSOAPdfEvent();
}

final class ContactApplicationClickEvent extends AccountDetailsEvent {
  final ContactActionItemType? contactActionItemType;
  final List<ContactNumberEntity> contactList;
  final String hpaNumber;

  ContactApplicationClickEvent(
      {required this.contactActionItemType,
      required this.contactList,
      required this.hpaNumber});
}

final class GetStatCardClickEvent extends AccountDetailsEvent {
  final String hpaNumber;

  GetStatCardClickEvent({
    required this.hpaNumber,
  });
}

final class ResendReceiptEvent extends AccountDetailsEvent {
  final PaymentHistoryItemEntity paymentHistoryItemEntity;

  const ResendReceiptEvent({required this.paymentHistoryItemEntity});
}

final class LaunchContactApplicationClickEvent extends AccountDetailsEvent {
  final ContactActionItemType? contactActionItemType;
  final ContactNumberEntity? contactNumberEntity;

  const LaunchContactApplicationClickEvent(
      {this.contactActionItemType, this.contactNumberEntity});
}

final class GetLatLongEvent extends AccountDetailsEvent {
  final String address;

  const GetLatLongEvent({required this.address});
}

final class PrintReceiptEvent extends AccountDetailsEvent {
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

final class GetLegalHistoryEvent extends AccountDetailsEvent {
  final DocSubTypes docSubTypes;

  const GetLegalHistoryEvent({required this.docSubTypes});
}

final class PennyDropEvent extends AccountDetailsEvent {
  final PaymentHistoryEntity? paymentHistoryEntity;
  final int? count;
  final bool isTryAgain;

  const PennyDropEvent(
      {required this.paymentHistoryEntity,
      this.count,
      this.isTryAgain = false});
}

final class ViewMoreOrLessEvent extends AccountDetailsEvent {
  final bool? isAlertListExpanded;

  const ViewMoreOrLessEvent({this.isAlertListExpanded});
}

final class ResetStateEvent extends AccountDetailsEvent {
  const ResetStateEvent();
}

final class ViewReceiptEvent extends AccountDetailsEvent {
  final PaymentHistoryItemEntity itemEntity;

  const ViewReceiptEvent({required this.itemEntity});
}
