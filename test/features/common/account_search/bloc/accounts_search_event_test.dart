import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";

// final class ConcreteAccountsSearchEvent extends AccountsSearchEvent {
//   const ConcreteAccountsSearchEvent(); // Constructor for the concrete subclass
// }

void main() {
  group("OnSearchTypeEvent", () {
    test("supports value comparisons", () {
      expect(
        OnSearchTypeEvent(searchText: "test"),
        OnSearchTypeEvent(searchText: "test"),
      );
    });

    // test("props should return empty list", () {
    //   final event =
    //       ConcreteAccountsSearchEvent(); // Concrete subclass instantiation
    //   expect(event.props, []);
    // });

    test("equality comparisons are correct", () {
      final event1 = OnSearchTypeEvent(searchText: "test");
      final event2 = OnSearchTypeEvent(searchText: "test");
      final event3 = OnSearchTypeEvent(searchText: "different");

      expect(event1, equals(event2));
      expect(event1, isNot(equals(event3)));
    });
  });
}
