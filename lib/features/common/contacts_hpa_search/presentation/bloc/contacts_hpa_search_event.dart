part of "contacts_hpa_search_bloc.dart";

sealed class AddAddressSearchHpaEvent {}

final class HpaNumberSearchEvent extends AddAddressSearchHpaEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;

  HpaNumberSearchEvent({this.allocatedAccountsReqEntity});
}
