part of 'performance_details_bloc.dart';


abstract class PerformanceDetailsState extends Equatable {
  const PerformanceDetailsState();

  @override
  List<Object?> get props => [];
}

class PerformanceDetailsInitialState extends PerformanceDetailsState {}

class PerformanceDetailsLoadingState extends PerformanceDetailsState {}

class PerformanceDetailsLoadedState extends PerformanceDetailsState {
  final PerformanceDetailsResponseModel responseModel;

  const PerformanceDetailsLoadedState(this.responseModel);

  @override
  List<Object?> get props => [responseModel];
}

class PerformanceDetailsErrorState extends PerformanceDetailsState {
  final String errorMessage;

  const PerformanceDetailsErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
