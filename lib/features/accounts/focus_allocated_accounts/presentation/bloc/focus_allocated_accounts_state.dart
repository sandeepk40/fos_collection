part of "focus_allocated_accounts_bloc.dart";

enum AllocatedAccountsStatus {
  initial,
  success,
  loading,
  linkedloanLoading,
  linkedloanCloseLoading,
  filterSearchLoading,
  searchStarted,
  linkedLoan,
  noDataFound,
  failure,
  none,
}

sealed class AllocatedAccountsState extends Equatable {
  const AllocatedAccountsState();

  @override
  List<Object?> get props => <Object?>[];
}

final class AllocatedAccountsWithFilterDataState
    extends AllocatedAccountsState {
  const AllocatedAccountsWithFilterDataState({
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
    this.status = AllocatedAccountsStatus.none,
    this.callId = "",
    this.accountDetailsEntity,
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
  final AllocatedAccountsStatus status;
  final String? callId;
  final Key? key;
  final bool? hasMultipleContactNumbers;
  final String? hpaNumber;
  final AccountDetailsEntity? accountDetailsEntity;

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
      String? message,
      List<ContactNumberEntity>? contactNumberListEntity,
      AllocatedAccountsStatus? status,
      String? callId,
      bool? hasMultipleContactNumbers,
      String? hpaNumber,
      AccountDetailsEntity? accountDetailsEntity,
      Key? key}) {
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
        message: message ?? this.message,
        contactNumberListEntity:
            contactNumberListEntity ?? this.contactNumberListEntity,
        status: status ?? this.status,
        callId: callId ?? this.callId,
        hasMultipleContactNumbers:
            hasMultipleContactNumbers ?? this.hasMultipleContactNumbers,
        hpaNumber: hpaNumber ?? this.hpaNumber,
        accountDetailsEntity: accountDetailsEntity ?? this.accountDetailsEntity,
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
        accountDetailsEntity,
        key
      ];
}
