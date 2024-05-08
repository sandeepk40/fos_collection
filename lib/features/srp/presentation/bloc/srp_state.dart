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

class SrpState extends Equatable {
  final SRPStatus status;
  final String errorMessage;
  final SRPDataEntity? srpDataEntity;
  final LatLng? currentLocation;
  final Key? key;
  SRPDetailsEntity? selectedSRPDetailsEntity;
  bool isSwipeUp;

  SrpState({
    this.key,
    this.status = SRPStatus.none,
    this.errorMessage = "",
    this.srpDataEntity,
    this.currentLocation,
    this.selectedSRPDetailsEntity,
    this.isSwipeUp = false,
  });

  SrpState copyWith({
    Key? key,
    SRPStatus? status,
    String? errorMessage,
    SRPDataEntity? srpDataEntity,
    LatLng? currentLocation,
    SRPDetailsEntity? selectedSRPDetailsEntity,
    bool? isSwipeUp,
  }) {
    return SrpState(
        key: key ?? this.key,
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        srpDataEntity: srpDataEntity ?? this.srpDataEntity,
        currentLocation: currentLocation ?? this.currentLocation,
        selectedSRPDetailsEntity:
            selectedSRPDetailsEntity ?? this.selectedSRPDetailsEntity,
        isSwipeUp: isSwipeUp ?? this.isSwipeUp);
  }

  @override
  List<Object?> get props => [
        key,
        status,
        errorMessage,
        srpDataEntity,
        currentLocation,
        selectedSRPDetailsEntity,
        isSwipeUp
      ];
}
