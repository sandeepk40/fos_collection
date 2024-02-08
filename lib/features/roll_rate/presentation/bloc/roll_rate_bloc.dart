import "package:collection/collection.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../data/repository_impl/roll_rate_repository_impl.dart";
import "../../domain/entities/roll_rate_entity.dart";
import "../../domain/repository/roll_rate_repository.dart";
import "roll_rate_event.dart";
import "roll_rate_state.dart";

class RollRateScreenBloc extends Bloc<RollRateEvent, RollRateState> {
  late RollRateRepository roleRateRepository;

  RollRateScreenBloc({
    RollRateRepository? roleRateRepository,
  }) : super(RollRateState(status: RollRateStatus.initial)) {
    this.roleRateRepository = roleRateRepository ??
        RollRateRepositoryImpl(networkInfo: NetworkConnectivityInfo());
    on<RollRateInitialEvent>(_getRollRateData);
    on<RollRateFilterTapEvent>(_getFilterSelectionData);
  }

  void handleFailure(Emitter<RollRateState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: RollRateStatus.failure));
  }

  Future<void> _getFilterSelectionData(
      RollRateFilterTapEvent event, Emitter<RollRateState> emit) async {
    emit(state.copyWith(
        selectedFilter: event.filterText,
        filteredData: state.data?[event.filterText] ?? []));
  }

  Future<void> _getRollRateData(
      RollRateInitialEvent event, Emitter<RollRateState> emit) async {
    emit(state.copyWith(status: RollRateStatus.loading));
    final Result<Map<String, List<RollRateEntity>?>> result =
        await roleRateRepository.fetchRollRateData();
    if (result is Success<Map<String, List<RollRateEntity>?>>) {
      var filters = result.data.keys.toList() ?? [];
      emit(state.copyWith(
          filtersChipList: filters,
          data: result.data,
          selectedFilter: filters.firstOrNull,
          filteredData: result.data[filters.firstOrNull],
          status: RollRateStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
