part of "filter_bloc.dart";

enum FilterDataStatus {
  initial,
  loaded,
  valueUpdated,
  loading,
  failure,
  none,
}

class FilterDataState {
  const FilterDataState(
      {this.filterList = const [],
      this.status = FilterDataStatus.none,
      this.currentSelectedFilterIndex = 0});
  final List<CategoryEntity> filterList;
  final FilterDataStatus status;
  final int currentSelectedFilterIndex;

  FilterDataState copyWith(
      {List<CategoryEntity>? filterList,
        FilterDataStatus? status,
      int? currentSelectedFilterIndex}) {
    return FilterDataState(
        filterList: filterList ?? this.filterList,
        status: status ?? this.status,
        currentSelectedFilterIndex:
            currentSelectedFilterIndex ?? this.currentSelectedFilterIndex);
  }

// @override
// List<Object?> get props => <Object?>[filterList, status,currentSelectedFilterIndex,selectedSubFilterValue];
}
