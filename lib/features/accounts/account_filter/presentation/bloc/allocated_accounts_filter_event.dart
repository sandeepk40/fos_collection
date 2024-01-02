part of "allocated_accounts_filter_bloc.dart";

@immutable
abstract class AllocatedAccountsFilterEvent {
  const AllocatedAccountsFilterEvent();
}

class FetchAllocatedAccountsFilterDataEvent extends AllocatedAccountsFilterEvent{}
class UpdateFilterDateEvent extends AllocatedAccountsFilterEvent {
  const UpdateFilterDateEvent({
    this.filterList = const [],
    this.isSortOptionSelected = false
  });
  final List<CategoryEntity> filterList;
  final bool isSortOptionSelected;

}

class UpdateSelectedCategoryEvent extends AllocatedAccountsFilterEvent {
  const UpdateSelectedCategoryEvent({
    this.selectedFilter,
    this.selectedIndex,
  });
  final CategoryEntity? selectedFilter;
  final int? selectedIndex;
}
class UpdateSelectedSubCategoryEvent extends AllocatedAccountsFilterEvent {
  const UpdateSelectedSubCategoryEvent({
    this.selectedFilter,

  });
  final SubCategoryEntity? selectedFilter;

}
class ResetFilterDataEvent extends AllocatedAccountsFilterEvent{}

