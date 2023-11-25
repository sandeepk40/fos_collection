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

class FilterDataState {
  const FilterDataState(
      {this.filterList = const [],
      this.status = FilterDataStatus.none,
      this.currentSelectedFilterIndex = 0,
      this.sortByCategoryIndex = 0});
  final List<CategoryEntity> filterList;
  final FilterDataStatus status;
  final int currentSelectedFilterIndex;
  final int sortByCategoryIndex;

  FilterDataState copyWith(
      {List<CategoryEntity>? filterList,
      FilterDataStatus? status,
      int? currentSelectedFilterIndex,
      int? sortByCategoryIndex}) {
    return FilterDataState(
        filterList: filterList ?? this.filterList,
        status: status ?? this.status,
        currentSelectedFilterIndex:
            currentSelectedFilterIndex ?? this.currentSelectedFilterIndex,
        sortByCategoryIndex: sortByCategoryIndex ?? this.sortByCategoryIndex);
  }

  // @override
  // List<Object?> get props => <Object?>[filterList, status,currentSelectedFilterIndex,selectedSubFilterValue];
}

class FetchedAllocatedAccountsFilterDataState
    extends AllocatedAccountsFilterState {
  final List<CategoryEntity> filterData;
  FetchedAllocatedAccountsFilterDataState(this.filterData);

  @override
  List<Object?> get props => [filterData];
}
