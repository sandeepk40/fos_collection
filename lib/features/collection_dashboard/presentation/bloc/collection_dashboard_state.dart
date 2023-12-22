part of 'collection_dashboard_bloc.dart';

abstract class CollectionDashboardState extends Equatable {
  const CollectionDashboardState();
}

enum CollectionDashboardStatus { intial, loading, loaded, failure }

class CollectionDashboardDataState extends CollectionDashboardState {
  CollectionDashboardDataState copyWith({
    int? tabIndex,
    CollectionDashboardStatus? status,
    String? errorMessage,
    bool? isOffline,
    String? toastMessage,
  }) {
    return CollectionDashboardDataState(
      tabIndex: tabIndex ?? this.tabIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isOffline: isOffline ?? this.isOffline,
      toastMessage: toastMessage,
    );
  }

  final int tabIndex;
  final CollectionDashboardStatus? status;
  final String? errorMessage;
  final bool? isOffline;
  final String? toastMessage;

  const CollectionDashboardDataState({
    required this.tabIndex,
    required this.status,
    this.errorMessage,
    this.isOffline,
    this.toastMessage,
  });

  @override
  List<Object?> get props =>
      [tabIndex, status, errorMessage, isOffline, toastMessage];
}
