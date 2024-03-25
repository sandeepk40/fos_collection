import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../data/model/performance_details_request_model.dart";
import "../../data/model/performance_details_response_model.dart";
import "../../data/repository_imp/performance_details_repository_impl.dart";
import "../../domain/entities/performance_entity.dart";
import "../../domain/repositories/performance_details_repository.dart";
import "performance_details_event.dart";
import "performance_details_state.dart";


class PerformanceDetailsScreenBloc extends Bloc<PerformanceDetailsEvent, PerformanceDetailsState> {
  late PerformanceDetailsRepository performanceDetailsRepository;

  PerformanceDetailsScreenBloc({
    PerformanceDetailsRepository? performanceDetailsRepository,
  }) : super(PerformanceDetailsState(status: PerformanceDetailsStatus.initial)) {
    this.performanceDetailsRepository = performanceDetailsRepository ??  PerformanceDetailsRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    on<PerformanceDetailsInitialEvent>(_getPerformanceDetails);
  }

  void handleFailure(Emitter<PerformanceDetailsState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: PerformanceDetailsStatus.failure));
  }


  Future<void> _getPerformanceDetails(PerformanceDetailsInitialEvent event, Emitter<PerformanceDetailsState> emit) async {
    emit(state.copyWith(status: PerformanceDetailsStatus.loading));
    final Result<List<PerformanceDetailsEntity>?> result = await performanceDetailsRepository.getReporteesPerformanceDetails(PerformanceDetailsRequestModel(), "100005595");
    if (result is Success<List<PerformanceDetailsEntity>?>) {
      emit(state.copyWith(
          data: result.data,
          status: PerformanceDetailsStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}