part of "hpa_search_bloc.dart";

sealed class HpaSearchEvent extends Equatable {}

final class HpaNumberSearchEvent extends HpaSearchEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;
  final NavigationFrom? navigationFrom;
  HpaNumberSearchEvent({this.allocatedAccountsReqEntity, this.navigationFrom});

  @override
  List<Object?> get props => [allocatedAccountsReqEntity, navigationFrom];
}

final class OnCheckInternetEvent extends HpaSearchEvent {
  OnCheckInternetEvent();
  @override
  List<Object?> get props => [];
}

final class GetBatteryLevelHpaSearchEvent extends HpaSearchEvent {
  @override
  List<Object?> get props => [];
}
