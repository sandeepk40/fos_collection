import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";

void main() {
  group("CloudTelephonyDataState", () {
    test("should create a copy of CloudTelephonyDataState with updated values",
        () {
      // Arrange
      final originalState = CloudTelephonyDataState(
        message: "STARTED",
        contactNumberListEntity: [
          ContactNumberEntity(phoneNumber: "8368771983"),
          ContactNumberEntity(phoneNumber: "8368771982"),
        ],
        status: CloudTelephonyStateStatus.initial,
        callId: "29918d9b-dc13-4db1-902c-e752d3b663c2",
        key: UniqueKey(),
        hasMultipleContactNumbers: true,
        hpaNumber: "8172928",
      );

      // Act
      final updatedState = originalState.copyWith(
        message: "Call in progress",
        contactNumberListEntity: [
          ContactNumberEntity(phoneNumber: "8368771985"),
        ],
        status: CloudTelephonyStateStatus.callApiSuccess,
        callId: "29918d9b-dc13-4db1-902c-e752d3b663c3",
        key: ValueKey(0),
        hasMultipleContactNumbers: false,
        hpaNumber: "8172926",
      );

      // Assert
      expect(updatedState.message, "Call in progress");
      expect(updatedState.contactNumberListEntity, hasLength(1));
      expect(updatedState.contactNumberListEntity[0].phoneNumber, "8368771985");
      expect(updatedState.status, CloudTelephonyStateStatus.callApiSuccess);
      expect(updatedState.callId, "29918d9b-dc13-4db1-902c-e752d3b663c3");
      expect(updatedState.key, isNot(originalState.key));
      expect(updatedState.hasMultipleContactNumbers, false);
      expect(updatedState.hpaNumber, "8172926");
    });

    test("should create a copy of CloudTelephonyDataState with the same values",
        () {
      // Arrange
      final originalState = CloudTelephonyDataState(
        message: "COMPLETED",
        contactNumberListEntity: [
          ContactNumberEntity(phoneNumber: "8368771983"),
          ContactNumberEntity(phoneNumber: "8368771988"),
        ],
        status: CloudTelephonyStateStatus.initial,
        callId: "29918d9b-dc13-4db1-902c-e752d3b663c2",
        key: UniqueKey(),
        hasMultipleContactNumbers: true,
        hpaNumber: "8172926",
      );

      // Act
      final copiedState = originalState.copyWith();

      // Assert
      expect(copiedState, equals(originalState));
    });
  });
}
