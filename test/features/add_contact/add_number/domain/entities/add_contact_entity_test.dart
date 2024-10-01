import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/add_contact_entity.dart";

void main() {
  group("AddContactEntity", () {
    test("props should return correct list of properties", () {
      // Arrange
      final entity = AddContactEntity();

      // Act
      final props = entity.props;

      // Assert
      expect(props, [null, null, null, null]);
    });

    test("equality should work correctly", () {
      // Arrange
      final entity1 = AddContactEntity();
      final entity2 = AddContactEntity();

      // Act & Assert
      expect(entity1 == entity2, true);
    });

    test("equality should handle different mobile numbers", () {
      // Arrange
      final entity1 = AddContactEntity()..mobileNumber = "1234567890";
      final entity2 = AddContactEntity()..mobileNumber = "0987654321";

      // Act & Assert
      expect(entity1 == entity2, false);
    });
    test("equality should handle different searchedHpaNumber ", () {
      // Arrange
      final entity1 = AddContactEntity()..searchedHpaNumber = "85678";
      final entity2 = AddContactEntity()..searchedHpaNumber = "85689";

      // Act & Assert
      expect(entity1 == entity2, false);
    });

    test("equality should handle different submit enabled states", () {
      // Arrange
      final entity1 = AddContactEntity()..isSubmitEnabled = true;
      final entity2 = AddContactEntity()..isSubmitEnabled = false;

      // Act & Assert
      expect(entity1 == entity2, false);
    });

    test("equality should handle both mobile number and submit enabled state",
        () {
      // Arrange
      final entity1 = AddContactEntity()
        ..mobileNumber = "1234567890"
        ..isSubmitEnabled = true;
      final entity2 = AddContactEntity()
        ..mobileNumber = "1234567890"
        ..isSubmitEnabled = true;

      // Act & Assert
      expect(entity1 == entity2, true);
    });
  });
}
