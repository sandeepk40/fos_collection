part of "sme_allocated_accounts_bloc.dart";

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

sealed class SmeAllocatedAccountsState extends Equatable {
  const SmeAllocatedAccountsState();

  @override
  List<Object?> get props => <Object?>[];
}

final class SmeAllocatedAccountsWithSearchState
    extends SmeAllocatedAccountsState {
  const SmeAllocatedAccountsWithSearchState({
    this.listAccounts = const [],
    this.collectionStatusList = const [],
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
  final List<SubCategoryEntity> collectionStatusList;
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

  SmeAllocatedAccountsWithSearchState copyWith(
      {List<AllocatedAccountEntity>? listAccounts,
      List<SubCategoryEntity>? collectionStatusList,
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
    return SmeAllocatedAccountsWithSearchState(
        listAccounts: listAccounts ?? this.listAccounts,
        collectionStatusList: collectionStatusList ?? this.collectionStatusList,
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
        collectionStatusList,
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
