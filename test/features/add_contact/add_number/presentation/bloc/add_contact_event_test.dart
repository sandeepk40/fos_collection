
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";

void main() {
  group("AddContactEvent", () {
    test("OnVerifyEvent should be equatable", () {
      final event1 = OnVerifyEvent(contactNumberList: []);
      final event2 = OnVerifyEvent(contactNumberList: []);
      final event3 = OnVerifyEvent(contactNumberList: [ContactNumberEntity()]);

      expect(event1, equals(event2)); // Same properties, should be equal
      expect(event1, isNot(equals(event3))); // Different properties, should not be equal
    });

    test("OnNumberUpdated should be equatable", () {
      final event1 = OnNumberUpdated(number: "123456");
      final event2 = OnNumberUpdated(number: "123456");
      final event3 = OnNumberUpdated(number: "654321");

      expect(event1, equals(event2)); // Same properties, should be equal
      expect(event1, isNot(equals(event3))); // Different properties, should not be equal
    });

    test("OnHpaNumberSearchEvent should be equatable", () {
      final entity1 = AllocatedAccountsReqEntity();
      final entity2 = AllocatedAccountsReqEntity();

      final event1 = OnHpaNumberSearchEvent(allocatedAccountsReqEntity: entity1);
      final event2 = OnHpaNumberSearchEvent(allocatedAccountsReqEntity: entity2);

      expect(event1, isNot(equals(event2))); // Same properties, should be equal
    });
  });
}
