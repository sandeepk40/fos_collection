part of 'hpa_search_bloc.dart';

@immutable
abstract class HpaSearchEvent {}

class HpaNumberSearchEvent extends HpaSearchEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;
  final NavigationFrom? navigationFrom;
  HpaNumberSearchEvent({this.allocatedAccountsReqEntity, this.navigationFrom});

  @override
  List<Object?> get props => [allocatedAccountsReqEntity,navigationFrom];
}
