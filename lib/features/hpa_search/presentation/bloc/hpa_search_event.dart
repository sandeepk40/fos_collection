part of "hpa_search_bloc.dart";

@immutable
abstract class HpaSearchEvent extends Equatable {}

class HpaNumberSearchEvent extends HpaSearchEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;
  final NavigationFrom? navigationFrom;
  HpaNumberSearchEvent({this.allocatedAccountsReqEntity, this.navigationFrom});

  @override
  List<Object?> get props => [allocatedAccountsReqEntity, navigationFrom];
}
class OnCheckInternetEvent extends HpaSearchEvent {
  OnCheckInternetEvent();
  @override
  List<Object?> get props => [];
}

class GetBatteryLevelHpaSearchEvent extends HpaSearchEvent {
  @override
  List<Object?> get props => [];
}
