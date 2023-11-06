import "dart:async";

import "package:bloc/bloc.dart";
import "package:equatable/equatable.dart";
import "../../data/datasource/remote/allocated_accounts_filters_remote_datasource.dart";
import "package:meta/meta.dart";
import "../../data/datasource/local/allocated_accounts_filters_db_datasource.dart";
import "../../data/repository_imp/allocated_accounts_filters_repository_impl.dart";
import "../../domain/entities/category_entity.dart";
import "../../domain/repositories/allocated_accounts_filters_repository.dart";



part "allocated_accounts_filter_event.dart";
part "allocated_accounts_filter_state.dart";

class AllocatedAccountsFilterBloc extends Bloc<AllocatedAccountsFilterEvent, AllocatedAccountsFilterState> {

  late AllocatedAccountsFiltersRepository filterRepository;
  List<CategoryEntity>? selectedFilterList =[];
  AllocatedAccountsFilterBloc([AllocatedAccountsFiltersRepository? filterRepositoryObject]) : super(FilterInitial()) {
    filterRepository = filterRepositoryObject ?? AllocatedAccountsFiltersRepositoryImpl(AllocatedAccountsFiltersDataSourceImpl(), AllocatedAccountsFiltersDbDataSourceImpl());
    on<FetchAllocatedAccountsFilterDataEvent>(_fetchAllocatedAccountsFilters);
    on<ClearAllAllocatedAccountsFilterDataEvent>(_clearAllocatedAccountsFilters);
  }

  FutureOr<void> _fetchAllocatedAccountsFilters(AllocatedAccountsFilterEvent event,
      Emitter<AllocatedAccountsFilterState> emit) async {
    emit(FilterLoadingState());
    if(selectedFilterList?.isNotEmpty == true){
      emit(FetchedAllocatedAccountsFilterDataState(selectedFilterList!));
    }else {
      List<CategoryEntity> result = await filterRepository
          .fetchFilterData();
      emit(FetchedAllocatedAccountsFilterDataState(result));
    }
  }

  FutureOr<void> _clearAllocatedAccountsFilters(ClearAllAllocatedAccountsFilterDataEvent event,
      Emitter<AllocatedAccountsFilterState> emit) async {
    emit(FilterLoadingState());
    selectedFilterList = [];
    List<CategoryEntity> result = await filterRepository
        .fetchFilterData();
    emit(FetchedAllocatedAccountsFilterDataState(result));
  }

}
