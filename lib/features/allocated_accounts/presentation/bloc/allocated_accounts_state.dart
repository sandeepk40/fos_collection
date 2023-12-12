part of "allocated_accounts_bloc.dart";

enum AllocatedAccountsStatus {
  initial,
  success,
  loading,
  filterSearchLoading,
  searchStarted,
  callFunctionalityLoading,
  contactListBottomSheet,
  callFailure,
  noDataFound,
  failure,
  none,
}

abstract class AllocatedAccountsState extends Equatable {
  const AllocatedAccountsState();

  @override
  List<Object?> get props => <Object?>[];
}

class AllocatedAccountsInitialState extends AllocatedAccountsState {
  const AllocatedAccountsInitialState({this.isSearched = false});
  final bool isSearched;
  @override
  List<Object> get props => [isSearched];
}

class AllocatedAccountsErrorState extends AllocatedAccountsState {
  const AllocatedAccountsErrorState(this.errorMessage,
      {this.isSearched = false});

  final String errorMessage;
  final bool isSearched;

  @override
  List<Object> get props => [errorMessage, isSearched];
}

class AllocatedAccountsLoadedState extends AllocatedAccountsState {
  const AllocatedAccountsLoadedState(
      {required this.listAccounts,
      required this.loadMore,
      required this.totalAllocatedAccounts,
      this.searchText = "",
      this.isSearched = false});

  final List<AllocatedAccountEntity> listAccounts;
  final bool loadMore;
  final int totalAllocatedAccounts;
  final bool isSearched;
  final String searchText;

  @override
  List<Object> get props =>
      [listAccounts, loadMore, totalAllocatedAccounts, isSearched, searchText];
}

class SearchInitialState extends AllocatedAccountsState {}

class SearchTapState extends AllocatedAccountsState {}

class AllocatedAccountsWithFilterDataState extends AllocatedAccountsState {
  const AllocatedAccountsWithFilterDataState(
      {this.listAccounts = const [],
      this.filterListWithSelectedItems = const [],
      this.collectionStatusList = const [],
      this.selectedFilterCount = 0,
      this.searchFilterModel,
      this.loadMore = false,
      this.totalAllocatedAccounts = 0,
      this.searchText = "",
      this.contactNumber = "",
      this.errorMessage = "",
      this.isSearched = false,
      this.contactNumberListEntity = const [],
      this.onlineCallResponseModel,
      this.status = AllocatedAccountsStatus.none});
  final List<AllocatedAccountEntity> listAccounts;
  final List<CategoryEntity> filterListWithSelectedItems;
  final List<SubCategoryEntity> collectionStatusList;
  final int selectedFilterCount;
  final SearchFilterEntity? searchFilterModel;
  final bool loadMore;
  final int totalAllocatedAccounts;
  final bool isSearched;
  final String searchText;
  final String? contactNumber;
  final String? errorMessage;
  final List<ContactNumberEntity> contactNumberListEntity;
  final AllocatedAccountsStatus status;
  final OnlineCallResponseModel? onlineCallResponseModel;

  AllocatedAccountsWithFilterDataState copyWith(
      {List<AllocatedAccountEntity>? listAccounts,
      List<CategoryEntity>? filterListWithSelectedItems,
      List<SubCategoryEntity>? collectionStatusList,
      int? selectedFilterCount,
      SearchFilterEntity? searchFilterModel,
      bool? loadMore,
      int? totalAllocatedAccounts,
      bool? isSearched,
      String? searchText,
      String? contactNumber,
      String? errorMessage,
      List<ContactNumberEntity>? contactNumberListEntity,
      OnlineCallResponseModel? onlineCallResponseModel,
      AllocatedAccountsStatus? status}) {
    return AllocatedAccountsWithFilterDataState(
        listAccounts: listAccounts ?? this.listAccounts,
        filterListWithSelectedItems:
            filterListWithSelectedItems ?? this.filterListWithSelectedItems,
        collectionStatusList: collectionStatusList ?? this.collectionStatusList,
        selectedFilterCount: selectedFilterCount ?? this.selectedFilterCount,
        searchFilterModel: searchFilterModel ?? this.searchFilterModel,
        loadMore: loadMore ?? this.loadMore,
        totalAllocatedAccounts:
            totalAllocatedAccounts ?? this.totalAllocatedAccounts,
        isSearched: isSearched ?? this.isSearched,
        searchText: searchText ?? this.searchText,
        contactNumber: contactNumber ?? this.contactNumber,
        errorMessage: errorMessage ?? this.errorMessage,
        contactNumberListEntity:
            contactNumberListEntity ?? this.contactNumberListEntity,
        onlineCallResponseModel:
            onlineCallResponseModel ?? this.onlineCallResponseModel,
        status: status ?? this.status);
  }

  @override
  List<Object?> get props => <Object?>[
        listAccounts,
        filterListWithSelectedItems,
        collectionStatusList,
        selectedFilterCount,
        searchFilterModel,
        loadMore,
        totalAllocatedAccounts,
        isSearched,
        searchText,
        contactNumber,
        errorMessage,
        contactNumberListEntity,
        onlineCallResponseModel,
        status
      ];
}
