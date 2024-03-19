import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";
class ConcreteAccountsSearchDataState extends AccountsSearchState {
  const ConcreteAccountsSearchDataState(); // Constructor for the concrete subclass

}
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
        status: AccountsSearchStatus.initial,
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
        status: AccountsSearchStatus.initial,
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
        status: AccountsSearchStatus.initial,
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
      expect(originalState.status, AccountsSearchStatus.initial);
    });
    test("copyWith should return a new instance with modified properties", () {
      final state = AccountsSearchDataState(
        searchText: "initial text",
        status: AccountsSearchStatus.initial,
      );

      final modifiedState = state.copyWith(
        searchText: "modified text",
        status: AccountsSearchStatus.loading,
      );

      expect(modifiedState.searchText, "modified text");
      expect(modifiedState.status, AccountsSearchStatus.loading);

      // Ensure modification in the copyWith method
      expect(modifiedState.props.contains("modified text"), true);
      expect(modifiedState.props.contains(AccountsSearchStatus.loading), true);

      // Ensure other properties remain unchanged
      expect(modifiedState.listAccounts, state.listAccounts);
      expect(modifiedState.filterListWithSelectedItems, state.filterListWithSelectedItems);
      // Add more checks for other properties as needed
    });

    test("props should return a list of all properties", () {
      final state = AccountsSearchDataState(
        searchText: "test text",
        status: AccountsSearchStatus.failure,
      );

      expect(
        state.props,
        [
          state.listAccounts,
          state.filterListWithSelectedItems,
          state.collectionStatusList,
          state.selectedFilterCount,
          state.searchFilterModel,
          state.loadMore,
          state.totalAllocatedAccounts,
          state.isSearched,
          state.searchText,
          state.contactNumber,
          state.message,
          state.contactNumberListEntity,
          AccountsSearchStatus.failure, // status
          state.callId,
          state.hasMultipleContactNumbers,
          state.hpaNumber,
          state.key,
        ],
      );
    });

    test("props should return empty list", () {
      final state = ConcreteAccountsSearchDataState(); // Concrete subclass instantiation
      expect(state.props, []);
    });

  });
}
