import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

@immutable
abstract class RollRateEvent extends Equatable {
  const RollRateEvent();
  @override
  List<Object> get props => [];
}

class RollRateInitialEvent extends RollRateEvent {
  const RollRateInitialEvent();
}

class RollRateFilterTapEvent extends RollRateEvent {
  final String? filterText;
  const RollRateFilterTapEvent({this.filterText});
}
