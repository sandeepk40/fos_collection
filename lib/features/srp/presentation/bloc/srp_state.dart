part of "srp_bloc.dart";

enum SRPStatus {
  initial,
  success,
  loading,
  failure,
  receivedShortestPath,
  none,
}

class SrpState extends Equatable {
  final SRPStatus status;
  final String errorMessage;
  final SRPDataEntity? srpDataEntity;
  final LatLng? currentLocation;
  final Key? key;

  SrpState({
    this.key,
    this.status = SRPStatus.none,
    this.errorMessage = "",
    this.srpDataEntity,
    this.currentLocation,
  });

  SrpState copyWith({
    Key? key,
    SRPStatus? status,
    String? errorMessage,
    SRPDataEntity? srpDataEntity,
    LatLng? currentLocation,
  }) {
    return SrpState(
        key: key ?? this.key,
        errorMessage: errorMessage ?? this.errorMessage,
        status: status ?? this.status,
        srpDataEntity: srpDataEntity ?? this.srpDataEntity,
        currentLocation: currentLocation ?? this.currentLocation);
  }

  @override
  List<Object?> get props => [key, status, errorMessage, srpDataEntity];
}
