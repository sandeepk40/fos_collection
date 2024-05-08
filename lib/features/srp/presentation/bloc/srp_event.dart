part of "srp_bloc.dart";

abstract class SrpEvent extends Equatable {
  const SrpEvent();
  @override
  List<Object> get props => [];
}

class SRPInitialEvent extends SrpEvent {
  const SRPInitialEvent();
}

class GetShortestPathEvent extends SrpEvent {
  const GetShortestPathEvent();
}

class OnMarkerTapEvent extends SrpEvent {
  final LatLng latLng;
  const OnMarkerTapEvent({required this.latLng});
}

class OnSRPBottomSheetSwipeEvent extends SrpEvent {
  final bool isSwipeUp;
  const OnSRPBottomSheetSwipeEvent({required this.isSwipeUp});
}
