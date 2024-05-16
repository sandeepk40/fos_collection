part of "srp_bloc.dart";

abstract class SRPEvent extends Equatable {
  const SRPEvent();
  @override
  List<Object> get props => [];
}

class SRPInitialEvent extends SRPEvent {
  const SRPInitialEvent();
}

class GetShortestPathEvent extends SRPEvent {
  const GetShortestPathEvent();
}

class OnMarkerTapEvent extends SRPEvent {
  final LatLng latLng;
  const OnMarkerTapEvent({required this.latLng});
}

class OnSRPBottomSheetSwipeEvent extends SRPEvent {
  final bool isSwipeUp;
  const OnSRPBottomSheetSwipeEvent({required this.isSwipeUp});
}

class OnSRPBottomSheetCardChangeEvent extends SRPEvent {
  final int activeCardPage;
  const OnSRPBottomSheetCardChangeEvent({required this.activeCardPage});
}

class AddMarkerOnMapEvent extends SRPEvent {
  const AddMarkerOnMapEvent();
}

class MapDirectionAPIFailureEvent extends SRPEvent {
  final String errorMessage;
  const MapDirectionAPIFailureEvent({required this.errorMessage});
}
