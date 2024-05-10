import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";

void main() {
  group("Notification Events Tests", () {
    test("NotificationInitialValuesEvent should have correct props", () {
      // Arrange
      final event1 = GetInitialValues();
      final event2 = GetInitialValues();
      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
    test("UpdateReadStatusEvent should have correct props", () {
      // Arrange
      final event1 = UpdateReadStatus(notificationId: "");
      final event2 = UpdateReadStatus(notificationId: "");
      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
    test("GetAccountDetails should have correct props", () {
      // Arrange
      final event1 = GetAccountDetails(hpaNo: "1203");
      final event2 = GetAccountDetails(hpaNo: "1203");
      // Act & Assert
      expect(event1.props, equals(event2.props));
    });
  });
}
