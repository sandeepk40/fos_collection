part of 'hpa_search_bloc.dart';

@immutable
abstract class HpaSearchEvent {}

class HpaNumberSearchEvent extends HpaSearchEvent {
  final AllocatedAccountsReqEntity? allocatedAccountsReqEntity;

  HpaNumberSearchEvent({this.allocatedAccountsReqEntity});

  @override
  List<Object?> get props => [allocatedAccountsReqEntity];
}
