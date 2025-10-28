part of "sme_account_details_bloc.dart";

sealed class AccountDetailsEvent extends Equatable {
  const AccountDetailsEvent();
  @override
  List<Object> get props => [];
}

final class GetAccountDetailsEvent extends AccountDetailsEvent {
  final SmeAccountDetailsRequestModel accountDetailsRequestModel;
  final String? customerEmail;
  final bool? legalInitiated;
  final bool? paymentHistoryExpand;

  const GetAccountDetailsEvent(
      {required this.accountDetailsRequestModel,
      this.customerEmail,
      this.legalInitiated,
      this.paymentHistoryExpand});
}

final class GetBatteryLevelAccDetailsEvent extends AccountDetailsEvent {}

final class AccountAccordionExpandEvent extends AccountDetailsEvent {
  final bool isExpanded;
  final int accordionIndex;
  final AccAccordionType accordionType;

  const AccountAccordionExpandEvent(
      {required this.isExpanded,
      required this.accordionIndex,
      required this.accordionType});
}

final class ResetStateEvent extends AccountDetailsEvent {
  const ResetStateEvent();
}
