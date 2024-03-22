

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import "package:network/repository/models/result.dart";

import "../../data/model/performance_details_request_model.dart";
import "../../data/model/performance_details_response_model.dart";
import "../../domain/entities/performance_entity.dart";
import "../../domain/repositories/performance_details_repository.dart";

part 'performance_details_event.dart';
part 'performance_details_state.dart';

class PerformanceDetailsBloc extends Bloc<PerformanceDetailsEvent, PerformanceDetailsState> {
  final PerformanceDetailsRepository repository;

  PerformanceDetailsBloc(this.repository) : super(PerformanceDetailsInitialState()) {
    on<FetchPerformanceDetailsEvent>(_fetchPerformanceDetails);
  }

  Future<void> _fetchPerformanceDetails(
      FetchPerformanceDetailsEvent event,
      Emitter<PerformanceDetailsState> emit
      ) async {
    emit(PerformanceDetailsLoadingState());
    try {
      final Result<PerformanceDetailsResponseModel> result = await repository.getReporteesPerformanceDetails(
          event.requestModel, event.userId
      );
     if(result is Success<PerformanceDetailsResponseModel>){
       emit(PerformanceDetailsLoadedState(result.data));
     }else {
       emit(PerformanceDetailsErrorState('Unknown error occurred'));
     }
    } catch (e) {
      emit(PerformanceDetailsErrorState('Unknown error occurred'));
    }
  }
}
