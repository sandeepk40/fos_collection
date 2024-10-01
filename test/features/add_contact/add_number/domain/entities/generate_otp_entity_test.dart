import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/generate_otp_entity.dart";

void main() {
  group("GenerateOtpEntity", () {
    test("props should return correct list of properties", () {
      // Arrange
      final entity =
          GenerateOtpEntity(message: "Test message", status: "success");

      // Act
      final props = entity.props;

      // Assert
      expect(props, ["Test message", "success"]);
    });

    test("equality should work correctly", () {
      // Arrange
      final entity1 =
          GenerateOtpEntity(message: "Test message", status: "success");
      final entity2 =
          GenerateOtpEntity(message: "Test message", status: "success");

      // Act & Assert
      expect(entity1 == entity2, true);
    });

    test("equality should handle different messages", () {
      // Arrange
      final entity1 =
          GenerateOtpEntity(message: "Message 1", status: "success");
      final entity2 =
          GenerateOtpEntity(message: "Message 2", status: "success");

      // Act & Assert
      expect(entity1 == entity2, false);
    });

    test("equality should handle different statuses", () {
      // Arrange
      final entity1 =
          GenerateOtpEntity(message: "Test message", status: "success");
      final entity2 =
          GenerateOtpEntity(message: "Test message", status: "failure");

      // Act & Assert
      expect(entity1 == entity2, false);
    });

    test("equality should handle both message and status", () {
      // Arrange
      final entity1 =
          GenerateOtpEntity(message: "Test message", status: "success");
      final entity2 =
          GenerateOtpEntity(message: "Test message", status: "success");

      // Act & Assert
      expect(entity1 == entity2, true);
    });
  });
}
