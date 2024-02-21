part of "collection_dashboard_bloc.dart";

abstract class CollectionDashboardState extends Equatable {
  const CollectionDashboardState();

  @override
  List<Object?> get props => <Object?>[];
}

enum CollectionDashboardStatus {
  initial,
  loading,
  loaded,
  failure,
  notificationsFetched,
  none,
  stateCounter
}

enum CollectionDashboardToastMessage {
  outboundSyncStarted,
  outboundSyncInProgress,
  outboundSyncFinished,
  outboundSyncFailed,
  uploadPartialSuccess,
  uploadFailure,
}

enum CollectionDashboardAlert {
  uploadSuccess,
  noLogToUpload,
}

class CollectionDashboardDataState extends CollectionDashboardState {
  CollectionDashboardDataState copyWith(
      {Key? key,
      int? tabIndex,
      CollectionDashboardStatus? status,
      String? errorMessage,
      bool? isOffline,
      bool? isShowLoader,
      CollectionDashboardToastMessage? toastMessage,
      CollectionDashboardAlert? alert,
      int? stateCounter
      }) {
    return CollectionDashboardDataState(
      key: key ?? this.key,
      tabIndex: tabIndex ?? this.tabIndex,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      isOffline: isOffline ?? this.isOffline,
      isShowLoader: isShowLoader,
      alert: alert,
      toastMessage: toastMessage,
      stateCounter: stateCounter ?? this.stateCounter
    );
  }

  final Key? key;
  final int tabIndex;
  final CollectionDashboardStatus? status;
  final String? errorMessage;
  final bool? isOffline;
  final bool? isShowLoader;
  final CollectionDashboardToastMessage? toastMessage;
  final CollectionDashboardAlert? alert;
  final int? stateCounter;

  const CollectionDashboardDataState(
      {this.key,
      required this.tabIndex,
      required this.status,
      this.errorMessage,
      this.isOffline,
      this.isShowLoader,
      this.toastMessage,
      this.alert,
      this.stateCounter
      });

  @override
  List<Object?> get props => [
        key,
        tabIndex,
        status,
        errorMessage,
        isOffline,
        isShowLoader,
        toastMessage,
        alert,
        stateCounter
      ];
}
