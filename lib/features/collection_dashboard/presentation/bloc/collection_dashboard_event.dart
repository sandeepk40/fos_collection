part of "collection_dashboard_bloc.dart";

abstract class CollectionDashboardEvent extends Equatable {
  const CollectionDashboardEvent();
}

class TabChangeEvent extends CollectionDashboardEvent {
  final int? tabIndex;
  final bool? isOffline;
  final DepositionChipFilterType? depositionChipFilterType;
  final DepositionNavigatePage? depositionNavigatePage;

  TabChangeEvent(
      {this.tabIndex,
      this.isOffline,
      this.depositionChipFilterType,
      this.depositionNavigatePage});

  @override
  List<Object?> get props => [tabIndex, isOffline, depositionNavigatePage];
}

class StartAccountSyncEvent extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

class UploadDebugEvent extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

class FetchNotificationEvent extends CollectionDashboardEvent {
  const FetchNotificationEvent();
  @override
  List<Object?> get props => [];
}
