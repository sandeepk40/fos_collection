import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";
import "package:google_maps_flutter/google_maps_flutter.dart";
import "../../domain/entities/fe_tracking_entity.dart";

enum FETrackingStatus {
  initial,
  success,
  loading,
  failure,
  none,
}

class FETrackingState extends Equatable {
  FETrackingState(
      {this.status = FETrackingStatus.none,
      this.trackingDataEntity,
      this.key,
      this.errorMessage,
      this.currentLocation});

  final FETrackingStatus status;
  final FETrackingDataEntity? trackingDataEntity;
  final Key? key;
  final String? errorMessage;
  final LatLng? currentLocation;

  FETrackingState copyWith({
    FETrackingStatus? status,
    FETrackingDataEntity? trackingDataEntity,
    Key? key,
    String? errorMessage,
    LatLng? currentLocation,
  }) {
    return FETrackingState(
        key: key ?? this.key,
        status: status ?? this.status,
        trackingDataEntity: trackingDataEntity ?? this.trackingDataEntity,
        errorMessage: errorMessage ?? this.errorMessage,
        currentLocation: currentLocation ?? this.currentLocation);
  }

  @override
  List<Object?> get props =>
      [status, trackingDataEntity, key, errorMessage, currentLocation];
}
