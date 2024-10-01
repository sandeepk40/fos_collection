part of "linked_loan_bloc.dart";

sealed class LinkedLoanEvent extends Equatable {
  const LinkedLoanEvent();
  @override
  List<Object> get props => [];
}

final class LinkedLoanInitialEvent extends LinkedLoanEvent {
  final AccountDetailsEntity accountDetailsEntity;
  final List<String> preSelectedCategories;
  final String preSelectedSearch;
  const LinkedLoanInitialEvent(
    this.accountDetailsEntity,
    this.preSelectedCategories,
    this.preSelectedSearch,
  );

  @override
  List<Object> get props => [
        accountDetailsEntity,
        preSelectedCategories,
        preSelectedSearch,
      ];
}

final class LoadMoreLinkedLoansEvent extends LinkedLoanEvent {}

final class UpdateSelectedChipEvent extends LinkedLoanEvent {
  final SubCategoryEntity selectedChip;
  const UpdateSelectedChipEvent(this.selectedChip);

  @override
  List<Object> get props => [selectedChip];
}

final class UpdateDataOnApplyFilterListEvent extends LinkedLoanEvent {
  final List<CategoryEntity> filterData;
  const UpdateDataOnApplyFilterListEvent(this.filterData);

  @override
  List<Object> get props => [filterData];
}

final class FilterRefreshEvent extends LinkedLoanEvent {}

final class OnSearchWidgetTapEvent extends LinkedLoanEvent {
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

final class OnExecutiveCallTapEvent extends LinkedLoanEvent {
  final String contactNumber;

  OnExecutiveCallTapEvent(this.contactNumber);
}

final class SearchBarSearchIconTapEvent extends LinkedLoanEvent {
  final String? searchText;

  SearchBarSearchIconTapEvent(this.searchText);
}

final class GetLatLongEvent extends LinkedLoanEvent {
  final String address;
  const GetLatLongEvent({required this.address});
}

final class FetchLinkedLoanEvent extends LinkedLoanEvent {
  final AccountDetailsEntity accountDetailsEntity;
  final bool? isBackFromSearch;
  const FetchLinkedLoanEvent(this.accountDetailsEntity,
      {this.isBackFromSearch = false});
}
