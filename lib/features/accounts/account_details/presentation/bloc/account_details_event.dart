part of "account_details_bloc.dart";

@immutable
abstract class AccountDetailsEvent extends Equatable {
  const AccountDetailsEvent();

  @override
  List<Object> get props => [];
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

class DecideOnlineCall extends AccountDetailsEvent {
  final BorrowerDetailsEntity? borrowerDetailsEntity;
  final ContactActionItemType? contactActionItemType;
  const DecideOnlineCall({
    required this.borrowerDetailsEntity,
    required this.contactActionItemType,
  });
}

class OnlineCallClickEvent extends AccountDetailsEvent {
  final String? customerNumber;
  const OnlineCallClickEvent({required this.customerNumber});
}

class LaunchContactApplicationClickEvent extends AccountDetailsEvent {
  final int? selectedContactNumberIndex;
  final ContactActionItemType? contactActionItemType;
  final ContactNumberEntity? contactNumberEntity;
  const LaunchContactApplicationClickEvent(
      {this.selectedContactNumberIndex,
      this.contactActionItemType,
      this.contactNumberEntity});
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

class ContactApplicationClickEvent extends AccountDetailsEvent {
  final ContactActionItemType? contactActionItemType;
  const ContactApplicationClickEvent({required this.contactActionItemType});
}

class OnlineCallStatusEvent extends AccountDetailsEvent {
  final String callerId;
  const OnlineCallStatusEvent({required this.callerId});
  @override
  List<Object> get props => [callerId];
}

class ResendReceiptEvent extends AccountDetailsEvent {
  final PaymentHistoryItemEntity paymentHistoryItemEntity;
  const ResendReceiptEvent({required this.paymentHistoryItemEntity});
}

class GetLatLongEvent extends AccountDetailsEvent {
  final String address;
  const GetLatLongEvent({required this.address});
}
