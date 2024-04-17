part of "linked_loan_bloc.dart";

enum LinkedLoanStatus {
  initial,
  success,
  loading,
  filterAndSearchLoading,
  failure,
  searchStarted,
  none,
}

class LinkedLoanState extends Equatable {
  final LinkedLoanStatus status;
  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity> chipsList;
  final int selectedFilterCount;
  final SearchFilterEntity? searchFilterModel;
  final String errorMessage;
  final LinkedLoanDataEntity? linkedLoanDataEntity;
  final bool isSearched;
  final bool loadMore;
  final String searchText;
  final List<LinkedLoanExecutiveEntity> linkedLoanExecutiveList;

  LinkedLoanState(
      {this.status = LinkedLoanStatus.none,
      this.chipsList = const [],
      this.filterListWithSelectedItems = const [],
      this.selectedFilterCount = 0,
      this.searchFilterModel,
      this.linkedLoanDataEntity,
      this.errorMessage = "",
      this.isSearched = false,
      this.loadMore = false,
      this.searchText = "",
      this.linkedLoanExecutiveList = const []});

  LinkedLoanState copyWith(
      {LinkedLoanStatus? status,
      List<CategoryEntity>? filterListWithSelectedItems,
      List<SubCategoryEntity>? chipsList,
      int? selectedFilterCount,
      SearchFilterEntity? searchFilterModel,
      String? errorMessage,
      LinkedLoanDataEntity? linkedLoanDataEntity,
      bool? isSearched,
      bool? loadMore,
      String? searchText,
      List<LinkedLoanExecutiveEntity>? linkedLoanExecutiveList}) {
    return LinkedLoanState(
        status: status ?? this.status,
        filterListWithSelectedItems:
            filterListWithSelectedItems ?? this.filterListWithSelectedItems,
        chipsList: chipsList ?? this.chipsList,
        selectedFilterCount: selectedFilterCount ?? this.selectedFilterCount,
        searchFilterModel: searchFilterModel ?? this.searchFilterModel,
        errorMessage: errorMessage ?? this.errorMessage,
        linkedLoanDataEntity: linkedLoanDataEntity ?? this.linkedLoanDataEntity,
        isSearched: isSearched ?? this.isSearched,
        loadMore: loadMore ?? this.loadMore,
        searchText: searchText ?? this.searchText,
        linkedLoanExecutiveList:
            linkedLoanExecutiveList ?? this.linkedLoanExecutiveList);
  }

  @override
  List<Object?> get props => [
        status,
        filterListWithSelectedItems,
        chipsList,
        selectedFilterCount,
        searchFilterModel,
        errorMessage,
        linkedLoanDataEntity,
        isSearched,
        loadMore,
        searchText,
        linkedLoanExecutiveList
      ];
}
