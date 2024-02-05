import "package:flutter_bloc/flutter_bloc.dart";
import "package:network/repository/models/result.dart";
import "package:collection/collection.dart";
import "../../data/repository_impl/roll_rate_repository_impl.dart";
import "../../domain/entities/roll_rate_entity.dart";
import "../../domain/entities/roll_rate_page_entity.dart";
import "../../domain/repository/roll_rate_repository.dart";
import "roll_rate_event.dart";
import "roll_rate_state.dart";

class RollRateScreenBloc extends Bloc<RollRateEvent, RollRateCompletedState> {
  late RollRateRepository roleRateRepository;
  late RollRatePageEntity rollRateData = RollRatePageEntity(pageData: {});

  RollRateScreenBloc({
    RollRateRepository? roleRateRepository,
  }) : super(RollRateCompletedState(status: RollRateStatus.initial)) {
    this.roleRateRepository = roleRateRepository ?? RollRateRepositoryImpl();
    on<RollRateInitialEvent>(_getRollRateData);
    on<RollRateFilterTapEvent>(_getFilterSelectionData);
  }

  void handleFailure(Emitter<RollRateCompletedState> emit, Fail failure) {
    emit(state.copyWith(
        errorMessage: failure.errorMessage ?? "",
        status: RollRateStatus.failure));
  }

  Future<void> _getFilterSelectionData(RollRateFilterTapEvent event,
      Emitter<RollRateCompletedState> emit) async {
    emit(state.copyWith(
        selectedFilter: event.filterText,
        filteredData: state.data?.pageData[event.filterText] ?? []));
  }

  Future<void> _getRollRateData(
      RollRateInitialEvent event, Emitter<RollRateCompletedState> emit) async {
    emit(state.copyWith(status: RollRateStatus.loading));
    final Result<RollRatePageEntity> result =
        await roleRateRepository.fetchRollRateData();
    if (result is Success<RollRatePageEntity>) {
      var filters = result.data.pageData.keys.toList() ?? [];
      emit(state.copyWith(
          filtersChipList: filters,
          data: result.data,
          selectedFilter: filters.first,
          filteredData: result.data.pageData[filters.firstOrNull],
          status: RollRateStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
