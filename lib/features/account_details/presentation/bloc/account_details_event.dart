part of "account_details_bloc.dart";

@immutable
abstract class AccountDetailsEvent extends Equatable {
  const AccountDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetAccountDetailsEvent extends AccountDetailsEvent {
  final AccountDetailsRequestModel accountDetailsRequestModel;
  const GetAccountDetailsEvent({required this.accountDetailsRequestModel});
}

class onlineCallClickEvent extends AccountDetailsEvent {
  final String agentNumber;
  final String customerNumber;
  const onlineCallClickEvent({required this.agentNumber,required this.customerNumber});
}

class noContactDetailsPresent extends AccountDetailsEvent {
  const noContactDetailsPresent();
}

class AccountAccordionExpandEvent extends AccountDetailsEvent {
  final bool isExpanded;
  final int accordionIndex;
  const AccountAccordionExpandEvent(
      {required this.isExpanded, required this.accordionIndex});
}
