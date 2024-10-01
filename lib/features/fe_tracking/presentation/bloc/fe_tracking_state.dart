import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "../../domain/entities/fe_tracking_entity.dart";

enum FETrackingStatus {
  initial,
  success,
  loading,
  updateBottomSheet,
  mapReload,
  failure,
  none,
}

final class FETrackingState extends Equatable {
  FETrackingState({
    this.status = FETrackingStatus.none,
    this.trackingDataEntity,
    this.selectedTrackingEntity,
    this.key,
    this.errorMessage,
    this.currentLocation,
    this.isSwipeUp = false,
  });

  final FETrackingStatus status;
  final FETrackingDataEntity? trackingDataEntity;
  final FETrackingEntity? selectedTrackingEntity;
  final Key? key;
  final String? errorMessage;
  final LatLng? currentLocation;
  bool isSwipeUp;

  FETrackingState copyWith({
    FETrackingStatus? status,
    FETrackingDataEntity? trackingDataEntity,
    FETrackingEntity? selectedTrackingEntity,
    Key? key,
    String? errorMessage,
    LatLng? currentLocation,
    bool? isSwipeUp,
  }) {
    return FETrackingState(
        key: key ?? this.key,
        status: status ?? this.status,
        trackingDataEntity: trackingDataEntity ?? this.trackingDataEntity,
        selectedTrackingEntity:
            selectedTrackingEntity ?? this.selectedTrackingEntity,
        errorMessage: errorMessage ?? this.errorMessage,
        currentLocation: currentLocation ?? this.currentLocation,
        isSwipeUp: isSwipeUp ?? this.isSwipeUp);
  }

  @override
  List<Object?> get props => [
        status,
        trackingDataEntity,
        selectedTrackingEntity,
        key,
        errorMessage,
        currentLocation,
        isSwipeUp
      ];
}
