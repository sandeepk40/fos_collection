part of "srp_bloc.dart";

enum SRPStatus {
  initial,
  success,
  loading,
  failure,
  receivedShortestPath,
  updateBottomSheet,
  none,
}

class SRPState extends Equatable {
  final SRPStatus status;
  final String errorMessage;
  final SRPDataEntity? srpDataEntity;
  final LatLng? currentLocation;
  final Key? key;
  SRPDetailsEntity? selectedSRPDetailsEntity;
  bool isSwipeUp;
  int activeCardPage;

  SRPState({
    this.key,
    this.status = SRPStatus.none,
    this.errorMessage = "",
    this.srpDataEntity,
    this.currentLocation,
    this.selectedSRPDetailsEntity,
    this.isSwipeUp = false,
    this.activeCardPage = 0,
  });

  SRPState copyWith({
    Key? key,
    SRPStatus? status,
    String? errorMessage,
    SRPDataEntity? srpDataEntity,
    LatLng? currentLocation,
    SRPDetailsEntity? selectedSRPDetailsEntity,
    bool? isSwipeUp,
    int? activeCardPage,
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
      activeCardPage: activeCardPage ?? this.activeCardPage,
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
        activeCardPage
      ];
}
