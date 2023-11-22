part of "allocated_accounts_filter_bloc.dart";

@immutable
abstract class AllocatedAccountsFilterEvent {
  const AllocatedAccountsFilterEvent();
}

class FetchAllocatedAccountsFilterDataEvent extends AllocatedAccountsFilterEvent{}
class UpdateFilterDateEvent extends AllocatedAccountsFilterEvent {
  const UpdateFilterDateEvent({
    this.filterList = const [],
  });
  final List<CategoryEntity> filterList;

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


