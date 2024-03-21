part of 'performance_details_bloc.dart';

abstract class PerformanceDetailsEvent extends Equatable {
  const PerformanceDetailsEvent();

  @override
  List<Object?> get props => [];
}

class FetchPerformanceDetailsEvent extends PerformanceDetailsEvent {
  final PerformanceDetailsRequestModel requestModel;
  final String userId;

  const FetchPerformanceDetailsEvent({
    required this.requestModel,
    required this.userId,
  });

  @override
  List<Object?> get props => [requestModel, userId];
}
