part of 'add_address_search_hpa_bloc.dart';

@immutable
abstract class AddAddressSearchHpaEvent {}

class HpaNumberSearchEvent extends AddAddressSearchHpaEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;

  HpaNumberSearchEvent({this.allocatedAccountsReqEntity});

  @override
  List<Object?> get props => [allocatedAccountsReqEntity];
}
