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

class AccountAccordionExpandEvent extends AccountDetailsEvent {
  final bool isExpanded;
  final int accordionIndex;
  const AccountAccordionExpandEvent(
      {required this.isExpanded, required this.accordionIndex});
}

class GetPaymentHistoryEvent extends AccountDetailsEvent {
  const GetPaymentHistoryEvent();
}

class GetSOAPdfEvent extends AccountDetailsEvent {
  const GetSOAPdfEvent();
}

