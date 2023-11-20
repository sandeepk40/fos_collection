part of "allocated_accounts_filter_bloc.dart";

enum FilterDataStatus {
  initial,
  loaded,
  valueUpdated,
  loading,
  failure,
  none,
}

abstract class AllocatedAccountsFilterState extends Equatable {
  const AllocatedAccountsFilterState();

  @override
  List<Object?> get props => <Object?>[];
}

class FilterDataState extends AllocatedAccountsFilterState {
  const FilterDataState(
      {this.filterList = const [], this.status = FilterDataStatus.none});
  final List<CategoryEntity> filterList;
  final FilterDataStatus status;

  FilterDataState copyWith(
      {List<CategoryEntity>? filterList, FilterDataStatus? status}) {
    return FilterDataState(
        filterList: filterList ?? this.filterList,
        status: status ?? this.status);
  }

  @override
  List<Object?> get props => <Object?>[filterList, status];
}

class FetchedAllocatedAccountsFilterDataState
    extends AllocatedAccountsFilterState {
  final List<CategoryEntity> filterData;
  FetchedAllocatedAccountsFilterDataState(this.filterData);

  @override
  List<Object?> get props => [filterData];
}


class FilterDataState1 extends AllocatedAccountsFilterState {
  FilterDataState1(this.filterListWithSelectedItems, this.collectionStatusList,
      this.selectedFilterCount, this.searchFilterModel);

  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity> collectionStatusList;
  final int selectedFilterCount;
  final SearchFilterEntity searchFilterModel;

  @override
  List<Object> get props => [
        filterListWithSelectedItems,
        collectionStatusList,
        selectedFilterCount,
        searchFilterModel
      ];
}
