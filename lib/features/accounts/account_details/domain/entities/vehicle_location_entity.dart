import "package:equatable/equatable.dart";

import "../../data/model/vehicle_location_history_response_model.dart";

class VehicleLocationEntity extends Equatable {
  final bool? isLoading;
  final List<VehicleLocationDetails> vehicleLocationDetails;

  const VehicleLocationEntity({
    this.isLoading ,
    this.vehicleLocationDetails = const [],
  });

  VehicleLocationEntity copyWith({
    bool? isLoading,
    List<VehicleLocationDetails>? vehicleLocationDetails,
  }) {
    return VehicleLocationEntity(
      isLoading: isLoading ?? this.isLoading,
      vehicleLocationDetails: vehicleLocationDetails ?? this.vehicleLocationDetails,
    );
  }

  @override
  List<Object?> get props => [isLoading, vehicleLocationDetails];
}