part of "linked_loan_bloc.dart";

enum LinkedLoanStatus {
  initial,
  success,
  loading,
  failure,
  filterDataLoading,
  searchStarted,
  none,
}

class LinkedLoanState extends Equatable {
  final LinkedLoanStatus status;
  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity> collectionStatusList;
  final int selectedFilterCount;
  final SearchFilterEntity? searchFilterModel;
  final String errorMessage;
  final LinkedLoanDataEntity? linkedLoanDataEntity;
  final bool isSearched;
  final bool loadMore;

  LinkedLoanState({
    this.status = LinkedLoanStatus.none,
    this.collectionStatusList = const [],
    this.filterListWithSelectedItems = const [],
    this.selectedFilterCount = 0,
    this.searchFilterModel,
    this.linkedLoanDataEntity,
    this.errorMessage = "",
    this.isSearched = false,
    this.loadMore = false,
  });

  LinkedLoanState copyWith({
    LinkedLoanStatus? status,
    List<CategoryEntity>? filterListWithSelectedItems,
    List<SubCategoryEntity>? collectionStatusList,
    int? selectedFilterCount,
    SearchFilterEntity? searchFilterModel,
    String? errorMessage,
    LinkedLoanDataEntity? linkedLoanDataEntity,
    bool? isSearched,
    bool? loadMore,
  }) {
    return LinkedLoanState(
      status: status ?? this.status,
      filterListWithSelectedItems:
          filterListWithSelectedItems ?? this.filterListWithSelectedItems,
      collectionStatusList: collectionStatusList ?? this.collectionStatusList,
      selectedFilterCount: selectedFilterCount ?? this.selectedFilterCount,
      searchFilterModel: searchFilterModel ?? this.searchFilterModel,
      errorMessage: errorMessage ?? this.errorMessage,
      linkedLoanDataEntity: linkedLoanDataEntity ?? this.linkedLoanDataEntity,
      isSearched: isSearched ?? this.isSearched,
      loadMore: loadMore ?? this.loadMore,
    );
  }

  @override
  List<Object?> get props => [
        status,
        filterListWithSelectedItems,
        collectionStatusList,
        selectedFilterCount,
        searchFilterModel,
        errorMessage,
        linkedLoanDataEntity,
        isSearched,
        loadMore,
      ];
}
