part of "accounts_search_bloc.dart";

enum AccountsSearchStatus {
  initial,
  success,
  onSearchsuccess,
  loading,
  filterSearchLoading,
  searchStarted,
  noDataFound,
  failure,
  none,
}

sealed class AccountsSearchState extends Equatable {
  const AccountsSearchState();

  @override
  List<Object?> get props => <Object?>[];
}

final class AccountsSearchDataState extends AccountsSearchState {
  const AccountsSearchDataState({
    this.listAccounts = const [],
    this.filterListWithSelectedItems = const [],
    this.collectionStatusList = const [],
    this.selectedFilterCount = 0,
    this.searchFilterModel,
    this.loadMore = false,
    this.totalAllocatedAccounts = 0,
    this.searchText = "",
    this.contactNumber = "",
    this.message = "",
    this.isSearched = false,
    this.contactNumberListEntity = const [],
    this.status = AccountsSearchStatus.none,
    this.callId = "",
    this.key,
    this.hasMultipleContactNumbers = false,
    this.hpaNumber = "",
  });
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
  final String? message;
  final List<ContactNumberEntity> contactNumberListEntity;
  final AccountsSearchStatus status;
  final String? callId;
  final Key? key;
  final bool? hasMultipleContactNumbers;
  final String? hpaNumber;

  AccountsSearchDataState copyWith(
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
      String? message,
      List<ContactNumberEntity>? contactNumberListEntity,
      AccountsSearchStatus? status,
      String? callId,
      bool? hasMultipleContactNumbers,
      String? hpaNumber,
      Key? key}) {
    return AccountsSearchDataState(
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
        message: message ?? this.message,
        contactNumberListEntity:
            contactNumberListEntity ?? this.contactNumberListEntity,
        status: status ?? this.status,
        callId: callId ?? this.callId,
        hasMultipleContactNumbers:
            hasMultipleContactNumbers ?? this.hasMultipleContactNumbers,
        hpaNumber: hpaNumber ?? this.hpaNumber,
        key: key ?? this.key);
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
        message,
        contactNumberListEntity,
        status,
        callId,
        hasMultipleContactNumbers,
        hpaNumber,
        key
      ];
}
