part of "srp_bloc.dart";

sealed class SRPEvent extends Equatable {
  const SRPEvent();
  @override
  List<Object> get props => [];
}

final class SRPInitialEvent extends SRPEvent {
  const SRPInitialEvent();
}

final class GetShortestPathEvent extends SRPEvent {
  const GetShortestPathEvent();
}

final class OnMarkerTapEvent extends SRPEvent {
  final LatLng latLng;
  const OnMarkerTapEvent({required this.latLng});
}

final class OnSRPBottomSheetSwipeEvent extends SRPEvent {
  final bool isSwipeUp;
  const OnSRPBottomSheetSwipeEvent({required this.isSwipeUp});
}

final class OnSRPBottomSheetCardChangeEvent extends SRPEvent {
  final int activeCardPage;
  const OnSRPBottomSheetCardChangeEvent({required this.activeCardPage});
}

final class AddMarkerOnMapEvent extends SRPEvent {
  const AddMarkerOnMapEvent();
}

final class MapDirectionAPIFailureEvent extends SRPEvent {
  final String errorMessage;
  const MapDirectionAPIFailureEvent({required this.errorMessage});
}
