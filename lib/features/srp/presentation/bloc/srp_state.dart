part of "srp_bloc.dart";

enum SRPStatus {
  initial,
  success,
  loading,
  failure,
  timeoutFailurePopup,
  receivedShortestPath,
  updateBottomSheet,
  none,
}

final class SRPState extends Equatable {
  final SRPStatus status;
  final String errorMessage;
  final SRPDataEntity? srpDataEntity;
  final LatLng? currentLocation;
  final Key? key;
  SRPDetailsEntity? selectedSRPDetailsEntity;
  bool isSwipeUp;
  int activeCardPage;
  bool isMarkerAndPathLoading;
  Map<PolylineId, Polyline> mapPolylines;

  SRPState({
    this.key,
    this.status = SRPStatus.none,
    this.errorMessage = "",
    this.srpDataEntity,
    this.currentLocation,
    this.selectedSRPDetailsEntity,
    this.isSwipeUp = false,
    this.activeCardPage = 0,
    this.isMarkerAndPathLoading = false,
    this.mapPolylines = const {},
  });

  SRPState copyWith({
    Key? key,
    SRPStatus? status,
    String? errorMessage,
    SRPDataEntity? srpDataEntity,
    LatLng? currentLocation,
    SRPDetailsEntity? selectedSRPDetailsEntity,
    bool? isSwipeUp,
    bool? isMarkerAndPathLoading,
    int? activeCardPage,
    Map<PolylineId, Polyline>? mapPolylines,
  }) {
    return SRPState(
      key: key ?? this.key,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
      srpDataEntity: srpDataEntity ?? this.srpDataEntity,
      currentLocation: currentLocation ?? this.currentLocation,
      selectedSRPDetailsEntity:
          selectedSRPDetailsEntity ?? this.selectedSRPDetailsEntity,
      isSwipeUp: isSwipeUp ?? this.isSwipeUp,
      isMarkerAndPathLoading:
          isMarkerAndPathLoading ?? this.isMarkerAndPathLoading,
      activeCardPage: activeCardPage ?? this.activeCardPage,
      mapPolylines: mapPolylines ?? this.mapPolylines,
    );
  }

  @override
  List<Object?> get props => [
        key,
        status,
        errorMessage,
        srpDataEntity,
        currentLocation,
        selectedSRPDetailsEntity,
        isSwipeUp,
        activeCardPage,
        mapPolylines
      ];
}
