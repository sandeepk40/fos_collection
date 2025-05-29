part of "collection_dashboard_bloc.dart";

sealed class CollectionDashboardEvent extends Equatable {
  const CollectionDashboardEvent();
}

final class TabChangeEvent extends CollectionDashboardEvent {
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

final class StartAccountSyncEvent extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

final class UploadDebugEvent extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

final class VisitToBaseUploadEvent extends CollectionDashboardEvent {
  final Function callbackFunction;

  VisitToBaseUploadEvent({required this.callbackFunction});
  @override
  List<Object?> get props => [callbackFunction];
}

final class HandleReferToWin extends CollectionDashboardEvent {
  @override
  List<Object?> get props => [];
}

final class FetchNotificationEvent extends CollectionDashboardEvent {
  const FetchNotificationEvent();
  @override
  List<Object?> get props => [];
}
