part of 'collection_dashboard_bloc.dart';

abstract class CollectionDashboardEvent extends Equatable {
  const CollectionDashboardEvent();
}

class TabChangeEvent extends CollectionDashboardEvent {
  final int? tabIndex;
  final bool? isOffline;

  TabChangeEvent({this.tabIndex,this.isOffline});

  @override
  List<Object?> get props => [tabIndex,isOffline];
}
class NetworkStatusEvent extends CollectionDashboardEvent {
  final bool? isOffline;
  const NetworkStatusEvent({this.isOffline});

  @override
  List<Object?> get props => [isOffline];
}

class StartAccountSyncEvent extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

