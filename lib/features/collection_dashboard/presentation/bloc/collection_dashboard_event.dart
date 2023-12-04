part of 'collection_dashboard_bloc.dart';

abstract class CollectionDashboardEvent extends Equatable {
  const CollectionDashboardEvent();
}

class TabChangeEvent extends CollectionDashboardEvent {
  final int tabIndex;

  TabChangeEvent({required this.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}

class StartAccountSyncEvent extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

