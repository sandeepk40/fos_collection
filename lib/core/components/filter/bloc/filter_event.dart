part of "filter_bloc.dart";

@immutable
abstract class FilterEvent {
  const FilterEvent();
}

class FetchAccountsFilterDataEvent extends FilterEvent {}

class UpdateFilterDataEvent extends FilterEvent {
  const UpdateFilterDataEvent(
      {this.filterList = const [], this.isSortOptionSelected = false});
  final List<CategoryEntity> filterList;
  final bool isSortOptionSelected;
}

class UpdateSelectedCategoryEvent extends FilterEvent {
  const UpdateSelectedCategoryEvent({
    this.selectedFilter,
    this.selectedIndex,
  });
  final CategoryEntity? selectedFilter;
  final int? selectedIndex;
}

class UpdateSelectedSubCategoryEvent extends FilterEvent {
  const UpdateSelectedSubCategoryEvent({
    this.selectedFilter,
  });
  final SubCategoryEntity? selectedFilter;
}

class ResetFilterDataEvent extends FilterEvent {}
