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
    List<RollRateEntity>? totalList = [];
    if (event.filterText == "ALL") {
      Iterable<RollRateEntity>? iterableList = [];
      for (var key in state.filtersChipList ?? []) {
        iterableList = state.data?.pageData[key];
        totalList.addAll(iterableList ?? []);
      }
    } else {
      totalList = state.data?.pageData[event.filterText];
    }
    emit(state.copyWith(
        selectedFilter: event.filterText, filteredData: totalList ?? []));
  }

  Future<void> _getRollRateData(
      RollRateInitialEvent event, Emitter<RollRateCompletedState> emit) async {
    emit(state.copyWith(status: RollRateStatus.loading));
    final Result<RollRatePageEntity> result =
        await roleRateRepository.fetchRollRateData();
    if (result is Success<RollRatePageEntity>) {
      var filters = result.data.pageData.keys.toList() ?? [];
      if (filters.length > 1) {
        filters.insert(0, "ALL");
      }
      List<RollRateEntity>? totalList = [];
      if (filters.any((element) => element == "ALL")) {
        Iterable<RollRateEntity>? iterableList = [];
        for (var key in filters) {
          iterableList = result.data.pageData[key];
          totalList.addAll(iterableList ?? []);
        }
      } else {
        totalList = result.data.pageData[filters.firstOrNull];
      }
      emit(state.copyWith(
          filtersChipList: filters,
          data: result.data,
          selectedFilter: filters.first,
          filteredData: totalList,
          status: RollRateStatus.success));
    } else if (result is Fail) {
      handleFailure(emit, result as Fail);
    }
  }
}
