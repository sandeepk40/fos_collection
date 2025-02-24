import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";

void main() {
  group("AddContactEvent", () {
    test("OnVerifyEvent should be equatable", () {
      final event1 =
          OnVerifyEvent(contactNumberList: [], mobileNumber: "", hpaNumber: "");
      final event2 =
          OnVerifyEvent(contactNumberList: [], mobileNumber: "", hpaNumber: "");
      final event3 = OnVerifyEvent(
          contactNumberList: [ContactNumberEntity()],
          mobileNumber: "",
          hpaNumber: "");

      expect(event1, equals(event2)); // Same properties, should be equal
      expect(event1,
          isNot(equals(event3))); // Different properties, should not be equal
    });

    test("OnNumberUpdated should be equatable", () {
      final event1 = OnNumberUpdated(number: "123456");
      final event2 = OnNumberUpdated(number: "123456");
      final event3 = OnNumberUpdated(number: "654321");

      expect(event1, equals(event2)); // Same properties, should be equal
      expect(event1,
          isNot(equals(event3))); // Different properties, should not be equal
    });
  });
}
