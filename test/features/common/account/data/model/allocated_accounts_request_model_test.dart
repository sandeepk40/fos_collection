import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/model/allocated_accounts_request_model.dart";
void main() {
  group("AllocatedAccountsReqModel Tests", () {
    test("Constructor", () {
      final model = AllocatedAccountsReqModel(
        allocationUser: "John Doe",
        lastSynchDate: "2024-03-31",
        pageNumber: 1,
        pageSize: 20,
        collectionStatus: ["Pending", "Paid"],
        ageing: ["30+", "60+"],
        rollRate: ["High", "Low"],
        actions: ["Call", "Email"],
        frequencyOfPayments: ["Monthly", "Weekly"],
        sortBy: "name",
        sortOrder: "asc",
        searchText: "Some search text",
      );
      expect(model.allocationUser, equals("John Doe"));
      expect(model.lastSynchDate, equals("2024-03-31"));
      expect(model.pageNumber, equals(1));
      expect(model.pageSize, equals(20));
      expect(model.collectionStatus, equals(["Pending", "Paid"]));
      expect(model.ageing, equals(["30+", "60+"]));
      expect(model.rollRate, equals(["High", "Low"]));
      expect(model.actions, equals(["Call", "Email"]));
      expect(model.frequencyOfPayments, equals(["Monthly", "Weekly"]));
      expect(model.sortBy, equals("name"));
      expect(model.sortOrder, equals("asc"));
      expect(model.searchText, equals("Some search text"));
    });
    test("Equatable", () {
      final model1 = AllocatedAccountsReqModel(
        allocationUser: "John Doe",
        lastSynchDate: "2024-03-31",
        pageNumber: 1,
        pageSize: 20,
        collectionStatus: ["Pending", "Paid"],
        ageing: ["30+", "60+"],
        rollRate: ["High", "Low"],
        actions: ["Call", "Email"],
        frequencyOfPayments: ["Monthly", "Weekly"],
        sortBy: "name",
        sortOrder: "asc",
        searchText: "Some search text",
      );
      final model2 = AllocatedAccountsReqModel(
        allocationUser: "John Doe",
        lastSynchDate: "2024-03-31",
        pageNumber: 1,
        pageSize: 20,
        collectionStatus: ["Pending", "Paid"],
        ageing: ["30+", "60+"],
        rollRate: ["High", "Low"],
        actions: ["Call", "Email"],
        frequencyOfPayments: ["Monthly", "Weekly"],
        sortBy: "name",
        sortOrder: "asc",
        searchText: "Some search text",
      );
      expect(model1, isNot(equals(model2)));
    });
  });
}
