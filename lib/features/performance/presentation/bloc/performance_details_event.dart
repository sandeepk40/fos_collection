import "package:equatable/equatable.dart";

sealed class PerformanceDetailsEvent extends Equatable {
  const PerformanceDetailsEvent();
  @override
  List<Object> get props => [];
}

final class PerformanceDetailsInitialEvent extends PerformanceDetailsEvent {
  const PerformanceDetailsInitialEvent();
}
