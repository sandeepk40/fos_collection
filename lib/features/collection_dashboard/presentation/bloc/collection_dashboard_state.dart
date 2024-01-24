part of 'collection_dashboard_bloc.dart';

abstract class CollectionDashboardState extends Equatable {
  const CollectionDashboardState();
}

enum CollectionDashboardStatus { intial, loading, loaded, failure , uploadLoading,uploadSuccess, uploadPartialSuccess,uploadFailure,noLogToUpload}

class CollectionDashboardDataState extends CollectionDashboardState {
  CollectionDashboardDataState copyWith({
    Key? key,
    int? tabIndex,
    CollectionDashboardStatus? status,
    String? errorMessage,
    bool? isOffline,
    String? message,
  }) {
    return CollectionDashboardDataState(
      key: key ?? this.key,
      tabIndex: tabIndex ?? this.tabIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isOffline: isOffline ?? this.isOffline,
      toastMessage: message,
    );
  }

  final Key? key;
  final int tabIndex;
  final CollectionDashboardStatus? status;
  final String? errorMessage;
  final bool? isOffline;
  final String? toastMessage;

  const CollectionDashboardDataState({
    this.key,
    required this.tabIndex,
    required this.status,
    this.errorMessage,
    this.isOffline,
    this.toastMessage,
  });

  @override
  List<Object?> get props =>
      [key, tabIndex, status, errorMessage, isOffline, toastMessage];
}
