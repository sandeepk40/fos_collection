part of "linked_loan_bloc.dart";

@immutable
abstract class LinkedLoanEvent extends Equatable {
  const LinkedLoanEvent();
  @override
  List<Object> get props => [];
}

class LinkedLoanInitialEvent extends LinkedLoanEvent {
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

class LoadMoreLinkedLoansEvent extends LinkedLoanEvent {}

class UpdateSelectedChipEvent extends LinkedLoanEvent {
  final SubCategoryEntity selectedChip;
  const UpdateSelectedChipEvent(this.selectedChip);

  @override
  List<Object> get props => [selectedChip];
}

class UpdateDataOnApplyFilterListEvent extends LinkedLoanEvent {
  final List<CategoryEntity> filterData;
  const UpdateDataOnApplyFilterListEvent(this.filterData);

  @override
  List<Object> get props => [filterData];
}

class FilterRefreshEvent extends LinkedLoanEvent {}

class OnSearchWidgetTapEvent extends LinkedLoanEvent {
  final bool? isSearchWidgetEnabled;
  const OnSearchWidgetTapEvent({this.isSearchWidgetEnabled});
}

class OnExecutiveCallTapEvent extends LinkedLoanEvent {
  final String contactNumber;

  OnExecutiveCallTapEvent(this.contactNumber);
}

class SearchBarSearchIconTapEvent extends LinkedLoanEvent {
  final String? searchText;

  SearchBarSearchIconTapEvent(this.searchText);
}

class GetLatLongEvent extends LinkedLoanEvent {
  final String address;
  const GetLatLongEvent({required this.address});
}

class FetchLinkedLoanEvent extends LinkedLoanEvent {
  final AccountDetailsEntity accountDetailsEntity;
  final bool? isBackFromSearch;
  const FetchLinkedLoanEvent(this.accountDetailsEntity,
      {this.isBackFromSearch = false});
}
