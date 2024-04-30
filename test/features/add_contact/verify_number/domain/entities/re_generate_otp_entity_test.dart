import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/entities/add_contact_api_entity.dart";

void main() {
  group("AddContactApiEntity tests", () {
    test("Creating an instance with message and status", () {
      final entity = AddContactApiEntity(message: "Success", status: "OK");
      expect(entity.message, "Success");
      expect(entity.status, "OK");
    });
    test("Creating an instance with only message", () {
      final entity = AddContactApiEntity(message: "Error");
      expect(entity.message, "Error");
      expect(entity.status, null);
    });
    test("Creating an instance with only status", () {
      final entity = AddContactApiEntity(status: "Failed");
      expect(entity.message, null);
      expect(entity.status, "Failed");
    });
    test("Creating an instance with no message or status", () {
      final entity = AddContactApiEntity();
      expect(entity.message, null);
      expect(entity.status, null);
    });
    test("Checking equality between two instances with same message and status", () {
      final entity1 = AddContactApiEntity(message: "Success", status: "OK");
      final entity2 = AddContactApiEntity(message: "Success", status: "OK");
      expect(entity1, equals(entity2));
    });
    test("Checking equality between two instances with different message and status", () {
      final entity1 = AddContactApiEntity(message: "Success", status: "OK");
      final entity2 = AddContactApiEntity(message: "Error", status: "Failed");
      expect(entity1, isNot(equals(entity2)));
    });
    test("Checking equality between two instances with null message and status", () {
      final entity1 = AddContactApiEntity();
      final entity2 = AddContactApiEntity();
      expect(entity1, equals(entity2));
    });
    test("Creating an instance with empty message", () {
      final entity = AddContactApiEntity(message: "");
      expect(entity.message, "");
      expect(entity.status, null);
    });
    test("Creating an instance with empty status", () {
      final entity = AddContactApiEntity(status: "");
      expect(entity.message, null);
      expect(entity.status, "");
    });
  });
}


