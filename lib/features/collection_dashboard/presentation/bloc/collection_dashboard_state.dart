part of 'collection_dashboard_bloc.dart';

abstract class CollectionDashboardState extends Equatable {
  const CollectionDashboardState();
}

enum CollectionDashboardStatus { intial, loading, loaded, failure }

class CollectionDashboardDataState extends CollectionDashboardState {
  CollectionDashboardDataState copyWith(
      {int? tabIndex,
      CollectionDashboardStatus? status,
      String? errorMessage}) {
    return CollectionDashboardDataState(
      tabIndex: tabIndex ?? this.tabIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  final int tabIndex;
  final CollectionDashboardStatus? status;
  final String? errorMessage;

  const CollectionDashboardDataState(
      {required this.tabIndex, required this.status, this.errorMessage});

  @override
  List<Object?> get props => [tabIndex, status, errorMessage];
}
