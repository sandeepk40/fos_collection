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

  const PrintDataEvent({required this.printerName,
    required this.printerId,
    required this.historyEntity,
    required this.itemEntity});
}


class GetAccountDetailsEvent extends AccountDetailsEvent {
  final AccountDetailsRequestModel accountDetailsRequestModel;
  final List<ContactNumberEntity>? listContactNumbers;
  final String? customerEmail;
  const GetAccountDetailsEvent(
      {required this.accountDetailsRequestModel,
      this.listContactNumbers,
      this.customerEmail});
}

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

class ResendReceiptEvent extends AccountDetailsEvent {
  final PaymentHistoryItemEntity paymentHistoryItemEntity;
  const ResendReceiptEvent({required this.paymentHistoryItemEntity});
}
