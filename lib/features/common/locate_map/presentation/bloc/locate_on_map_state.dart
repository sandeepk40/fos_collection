part of "locate_on_map_bloc.dart";

enum LocateOnMapStatus {
  initial,
  showloader,
  success,
  currentLocationNotFound,
  none,
}

final class LocateOnMapDataState extends Equatable {
  const LocateOnMapDataState({
    this.locateOnMapStatus,
    this.latLng,
    this.locateMapAddress,
    this.stateCounter,
    this.key,
  });

  final Key? key;
  final int? stateCounter;

  //TODO: This will use in later part
  final LatLng? latLng;
  final LocateMapAddress? locateMapAddress;
  final LocateOnMapStatus? locateOnMapStatus;

  LocateOnMapDataState copyWith(
      {Key? key,
      final LocateOnMapStatus? locateOnMapStatus,
      final LatLng? latLng,
      final LocateMapAddress? locateMapAddress,
      final int? stateCounter}) {
    return LocateOnMapDataState(
      key: key ?? this.key,
      latLng: latLng ?? this.latLng,
      locateOnMapStatus: locateOnMapStatus ?? this.locateOnMapStatus,
      locateMapAddress: locateMapAddress ?? this.locateMapAddress,
      stateCounter: stateCounter ?? this.stateCounter,
    );
  }

  @override
  List<Object?> get props =>
      [key, locateOnMapStatus, stateCounter, locateMapAddress, latLng];
}
