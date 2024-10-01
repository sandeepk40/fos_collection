import "package:equatable/equatable.dart";

sealed class RollRateEvent extends Equatable {
  const RollRateEvent();
  @override
  List<Object> get props => [];
}

final class RollRateInitialEvent extends RollRateEvent {
  const RollRateInitialEvent();
}

final class RollRateFilterTapEvent extends RollRateEvent {
  final String? filterText;
  const RollRateFilterTapEvent({this.filterText});
}
