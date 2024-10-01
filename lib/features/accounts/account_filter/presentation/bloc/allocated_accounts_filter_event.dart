part of "allocated_accounts_filter_bloc.dart";

sealed class AllocatedAccountsFilterEvent {
  const AllocatedAccountsFilterEvent();
}

final class FetchAllocatedAccountsFilterDataEvent
    extends AllocatedAccountsFilterEvent {}

final class UpdateFilterDateEvent extends AllocatedAccountsFilterEvent {
  const UpdateFilterDateEvent(
      {this.filterList = const [], this.isSortOptionSelected = 0});
  final List<CategoryEntity> filterList;
  final int isSortOptionSelected;
}

final class UpdateSelectedCategoryEvent extends AllocatedAccountsFilterEvent {
  const UpdateSelectedCategoryEvent({
    this.selectedFilter,
    this.selectedIndex,
  });
  final CategoryEntity? selectedFilter;
  final int? selectedIndex;
}

final class UpdateSelectedSubCategoryEvent
    extends AllocatedAccountsFilterEvent {
  const UpdateSelectedSubCategoryEvent({
    this.selectedFilter,
  });
  final SubCategoryEntity? selectedFilter;
}

class ResetFilterDataEvent extends AllocatedAccountsFilterEvent {}
