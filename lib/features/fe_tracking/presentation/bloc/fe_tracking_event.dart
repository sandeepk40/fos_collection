import "package:equatable/equatable.dart";

sealed class FETrackingEvent extends Equatable {
  const FETrackingEvent();

  @override
  List<Object> get props => [];
}

final class FETrackingInitialEvent extends FETrackingEvent {
  const FETrackingInitialEvent();
}

final class OnFETrackingBottomSheetSwipeEvent extends FETrackingEvent {
  final bool isSwipeUp;

  const OnFETrackingBottomSheetSwipeEvent({required this.isSwipeUp});
}

final class OnFETrackingAddMarkerOnMapEvent extends FETrackingEvent {
  const OnFETrackingAddMarkerOnMapEvent();
}

final class OnFETrackingMarkerTapEvent extends FETrackingEvent {
  final String userId;
  const OnFETrackingMarkerTapEvent({required this.userId});
}
