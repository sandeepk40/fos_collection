import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:mocktail/mocktail.dart";

void main() {
  group("DecideOnlineCallEvent", () {
    test("should have correct props", () {
      // Arrange
      final event1 = DecideOnlineCallEvent(
        contactNumberEntity: [ContactNumberEntity(phoneNumber: "8368771983")],
        hpaNumber: "908789",
      );

      final event2 = DecideOnlineCallEvent(
        contactNumberEntity: [ContactNumberEntity(phoneNumber: "8368771986")],
        hpaNumber: "908789",
      );

      // Act & Assert
      expect(event1.props, [event1.contactNumberEntity, event1.hpaNumber]);
      expect(event2.props, [event2.contactNumberEntity, event2.hpaNumber]);
    });

    test("instances with the same values should be equal", () {
      // Arrange
      final event1 = DecideOnlineCallEvent(
        contactNumberEntity: [ContactNumberEntity(phoneNumber: "8368771983")],
        hpaNumber: "908789",
      );

      final event2 = DecideOnlineCallEvent(
        contactNumberEntity: [ContactNumberEntity(phoneNumber: "8368771983")],
        hpaNumber: "908789",
      );

      // Act & Assert
      expect(event1, equals(event2));
    });
  });

  group("OnlineOfflineContactsCallEvent", () {
    test("should have correct props", () {
      // Arrange
      final event1 =
          OnlineOfflineContactsCallEvent(selectedContactNumber: "8368771983");
      final event2 =
          OnlineOfflineContactsCallEvent(selectedContactNumber: "8368771986");

      // Act & Assert
      expect(event1.props, [event1.selectedContactNumber]);
      expect(event2.props, [event2.selectedContactNumber]);
    });

    test("instances with the same values should be equal", () {
      // Arrange
      final event1 =
          OnlineOfflineContactsCallEvent(selectedContactNumber: "8368771986");
      final event2 =
          OnlineOfflineContactsCallEvent(selectedContactNumber: "8368771986");

      // Act & Assert
      expect(event1, equals(event2));
    });
  });

  group("OnlineCallStatusEvent", () {
    test("should have correct props", () {
      // Arrange
      final event1 = OnlineCallStatusEvent(
          callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2");
      final event2 = OnlineCallStatusEvent(
          callerId: "29918d9b-dc13-4db1-902c-e752d3b663c8");

      // Act & Assert
      expect(event1.props, [event1.callerId]);
      expect(event2.props, [event2.callerId]);
    });

    test("instances with the same values should be equal", () {
      // Arrange
      final event1 = OnlineCallStatusEvent(
          callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2");
      final event2 = OnlineCallStatusEvent(
          callerId: "29918d9b-dc13-4db1-902c-e752d3b663c2");

      // Act & Assert
      expect(event1, equals(event2));
    });
  });
}
