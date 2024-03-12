import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account_search/bloc/accounts_search_bloc.dart";

void main() {
  group("OnSearchTypeEvent", () {
    test("supports value comparisons", () {
      expect(
        OnSearchTypeEvent(searchText: "test"),
        OnSearchTypeEvent(searchText: "test"),
      );
    });

    test("toString returns correct representation", () {
      final event = OnSearchTypeEvent(searchText: "test");
      expect(event.toString(), "OnSearchTypeEvent(searchText: test)");
    });

    test("equality comparisons are correct", () {
      final event1 = OnSearchTypeEvent(searchText: "test");
      final event2 = OnSearchTypeEvent(searchText: "test");
      final event3 = OnSearchTypeEvent(searchText: "different");

      expect(event1, equals(event2));
      expect(event1, isNot(equals(event3)));
    });
  });
}
