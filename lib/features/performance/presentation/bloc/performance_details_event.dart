import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

@immutable
abstract class PerformanceDetailsEvent extends Equatable {
  const PerformanceDetailsEvent();
  @override
  List<Object> get props => [];
}

class PerformanceDetailsInitialEvent extends PerformanceDetailsEvent {
  const PerformanceDetailsInitialEvent();
}
