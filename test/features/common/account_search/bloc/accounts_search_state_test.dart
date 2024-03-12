import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";

void main() {
  group("AccountsSearchDataState", () {
    test("supports value comparisons", () {
      final state1 = AccountsSearchDataState(
        listAccounts: [],
        filterListWithSelectedItems: [],
        collectionStatusList: [],
        selectedFilterCount: 0,
        searchFilterModel: null,
        loadMore: false,
        totalAllocatedAccounts: 0,
        isSearched: false,
        searchText: "",
        contactNumber: null,
        message: null,
        contactNumberListEntity: [],
        status: AccountsSearchStatus.none,
        callId: null,
        hasMultipleContactNumbers: null,
        hpaNumber: null,
      );

      final state2 = AccountsSearchDataState(
        listAccounts: [],
        filterListWithSelectedItems: [],
        collectionStatusList: [],
        selectedFilterCount: 0,
        searchFilterModel: null,
        loadMore: false,
        totalAllocatedAccounts: 0,
        isSearched: false,
        searchText: "",
        contactNumber: null,
        message: null,
        contactNumberListEntity: [],
        status: AccountsSearchStatus.none,
        callId: null,
        hasMultipleContactNumbers: null,
        hpaNumber: null,
      );

      expect(state1, state2);
    });

    test("copyWith creates a copy with updated fields", () {
      final originalState = AccountsSearchDataState(
        listAccounts: [],
        filterListWithSelectedItems: [],
        collectionStatusList: [],
        selectedFilterCount: 0,
        searchFilterModel: null,
        loadMore: false,
        totalAllocatedAccounts: 0,
        isSearched: false,
        searchText: "",
        contactNumber: null,
        message: null,
        contactNumberListEntity: [],
        status: AccountsSearchStatus.none,
        callId: null,
        hasMultipleContactNumbers: null,
        hpaNumber: null,
      );

      final updatedState = originalState.copyWith(
        searchText: "test",
        status: AccountsSearchStatus.loading,
      );

      expect(updatedState.searchText, "test");
      expect(updatedState.status, AccountsSearchStatus.loading);
      expect(originalState.searchText, "");
      expect(originalState.status, AccountsSearchStatus.none);
    });
  });
}
