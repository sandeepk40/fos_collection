part of "allocated_accounts_bloc.dart";

sealed class AllocatedAccountsEvent extends Equatable {
  const AllocatedAccountsEvent();
  @override
  List<Object> get props => [];
}

final class LoadMoreAllocatedAccountsEvent extends AllocatedAccountsEvent {}

final class GetAllocatedAccountsEvent extends AllocatedAccountsEvent {
  const GetAllocatedAccountsEvent({this.hpaNumbers = "", this.selectedFilter});
  final String hpaNumbers;
  final FilterType? selectedFilter;
}

final class OnSearchWidgetTapEvent extends AllocatedAccountsEvent {
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

final class OnSearchIconTapEvent extends AllocatedAccountsEvent {
  final String? searchText;
  const OnSearchIconTapEvent({this.searchText});
}

final class OnLinkedLoanTapEvent extends AllocatedAccountsEvent {
  final String hpa;
  const OnLinkedLoanTapEvent({required this.hpa});

  @override
  List<Object> get props => [hpa];
}

final class UpdateDataOnApplyFilterEvent extends AllocatedAccountsEvent {
  final List<CategoryEntity> filterData;
  const UpdateDataOnApplyFilterEvent(this.filterData);

  @override
  List<Object> get props => [filterData];
}

final class UpdateSelectedCollectionChipEvent extends AllocatedAccountsEvent {
  final SubCategoryEntity selectedCollectionChip;
  const UpdateSelectedCollectionChipEvent(this.selectedCollectionChip);
  @override
  List<Object> get props => [selectedCollectionChip];
}

final class FilterRefreshEvent extends AllocatedAccountsEvent {}
