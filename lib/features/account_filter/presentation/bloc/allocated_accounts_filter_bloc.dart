import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "../../../allocated_accounts/domain/entities/search_filter_entity.dart";
import "package:meta/meta.dart";
import "../../domain/entities/category_entity.dart";



part "allocated_accounts_filter_event.dart";
part "allocated_accounts_filter_state.dart";

class AllocatedAccountsFilterBloc extends Bloc<AllocatedAccountsFilterEvent, FilterDataState> {

  List<CategoryEntity>? selectedFilterList =[];
  int currentSelectedFilterIndex = 0;
  AllocatedAccountsFilterBloc() : super(FilterDataState(status: FilterDataStatus.initial)) {
    on<UpdateFilterDateEvent>(_updateFilterData);
    on<UpdateSelectedMainFilterDateEvent>(_updateSelectedFilterData);
  }

  FutureOr<void> _updateFilterData(UpdateFilterDateEvent event, Emitter<FilterDataState> emit) async {
    selectedFilterList = event.filterList;
    emit(state.copyWith(filterList:selectedFilterList,status: FilterDataStatus.loaded ,currentSelectedFilterIndex: currentSelectedFilterIndex));
  }

  FutureOr<void> _updateSelectedFilterData(UpdateSelectedMainFilterDateEvent event, Emitter<FilterDataState> emit) async {
    selectedFilterList = event.selectedFilter;
    emit(state.copyWith(filterList:event.selectedFilter,status: FilterDataStatus.valueUpdated ,currentSelectedFilterIndex: event.currentSelectedFilterIndex));
  }
}
