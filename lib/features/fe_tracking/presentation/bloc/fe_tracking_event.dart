import "package:equatable/equatable.dart";
import "package:flutter/foundation.dart";

@immutable
abstract class FETrackingEvent extends Equatable {
  const FETrackingEvent();

  @override
  List<Object> get props => [];
}

class FETrackingInitialEvent extends FETrackingEvent {
  const FETrackingInitialEvent();
}

class OnFETrackingBottomSheetSwipeEvent extends FETrackingEvent {
  final bool isSwipeUp;

  const OnFETrackingBottomSheetSwipeEvent({required this.isSwipeUp});
}

class OnFETrackingAddMarkerOnMapEvent extends FETrackingEvent {
  const OnFETrackingAddMarkerOnMapEvent();
}

class OnFETrackingMarkerTapEvent extends FETrackingEvent {
  final String userId;
  const OnFETrackingMarkerTapEvent({required this.userId});
}
