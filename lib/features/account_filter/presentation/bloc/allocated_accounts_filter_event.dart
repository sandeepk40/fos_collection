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
class UpdateSelectedMainFilterDateEvent extends AllocatedAccountsFilterEvent {
  const UpdateSelectedMainFilterDateEvent({
    required this.selectedFilter,
    this.currentSelectedFilterIndex = 0
  });
  final List<CategoryEntity> selectedFilter;
  final int currentSelectedFilterIndex;

}
class UpdateSelectedSubFilterDateEvent extends AllocatedAccountsFilterEvent {
  const UpdateSelectedSubFilterDateEvent({
    this.selectedFilter
  });
  final SubCategoryEntity? selectedFilter;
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

