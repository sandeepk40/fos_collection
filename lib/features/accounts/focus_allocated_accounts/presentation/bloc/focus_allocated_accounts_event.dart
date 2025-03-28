part of "focus_allocated_accounts_bloc.dart";

sealed class FocusAllocatedAccountsEvent extends Equatable {
  const FocusAllocatedAccountsEvent();
  @override
  List<Object> get props => [];
}

final class LoadMoreAllocatedAccountsEvent extends FocusAllocatedAccountsEvent {}

final class GetAllocatedAccountsEvent extends FocusAllocatedAccountsEvent {
  const GetAllocatedAccountsEvent({this.hpaNumbers = "", this.selectedFilter});
  final String hpaNumbers;
  final FilterType? selectedFilter;
}

final class OnSearchWidgetTapEvent extends FocusAllocatedAccountsEvent {
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

final class OnSearchIconTapEvent extends FocusAllocatedAccountsEvent {
  final String? searchText;
  const OnSearchIconTapEvent({this.searchText});
}

final class OnLinkedLoanTapEvent extends FocusAllocatedAccountsEvent {
  final String hpa;
  const OnLinkedLoanTapEvent({required this.hpa});

  @override
  List<Object> get props => [hpa];
}

final class UpdateDataOnApplyFilterEvent extends FocusAllocatedAccountsEvent {
  final List<CategoryEntity> filterData;
  const UpdateDataOnApplyFilterEvent(this.filterData);

  @override
  List<Object> get props => [filterData];
}

final class UpdateSelectedCollectionChipEvent extends FocusAllocatedAccountsEvent {
  final SubCategoryEntity selectedCollectionChip;
  const UpdateSelectedCollectionChipEvent(this.selectedCollectionChip);
  @override
  List<Object> get props => [selectedCollectionChip];
}

final class FilterRefreshEvent extends FocusAllocatedAccountsEvent {}
