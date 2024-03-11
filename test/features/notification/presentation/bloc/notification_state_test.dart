
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/notifications/domain/entities/notification_entity.dart";
import "package:fos_collection/features/notifications/presentation/bloc/notification_bloc.dart";

void main() {
  group("NotificationState", () {
    test("copyWith should create a new instance with updated values", () {
      // Arrange
      final originalState = NotificationState(
        state_key: ValueKey(1),
        networkStatus: true,
        errorMessage: "",
        isNotificationItemClicked: true,
        selectedNotification: NotificationEntity(),
        notificationList:[]
      );

      // Act
      final updatedState = originalState.copyWith(
          state_key: ValueKey(2),
          networkStatus: false,
          errorMessage: "Something went wrong",
          isNotificationItemClicked: false,
          selectedNotification: NotificationEntity(),
          notificationList:[]
      );

      // Assert
      expect(updatedState.state_key, equals(ValueKey(2)));
      expect(updatedState.networkStatus, equals(false));
      expect(updatedState.errorMessage, equals("Something went wrong"));
      expect(updatedState.isNotificationItemClicked, equals(false));
    });

    test("copyWith should handle null values correctly", () {
      // Arrange
      final originalState = NotificationState(notificationList: []);

      // Act
      final updatedState = originalState.copyWith(
          state_key: ValueKey(1),
          networkStatus: true,
          errorMessage: null,
          isNotificationItemClicked: true,
          selectedNotification: NotificationEntity(),
          notificationList:[]
      );

      // Assert
      expect(updatedState.errorMessage, isNull);
    });

    test("props should reflect equality correctly", () {
      // Arrange
      final state1 = NotificationState(
          state_key: ValueKey(1),
          networkStatus: true,
          errorMessage: "",
          isNotificationItemClicked: true,
          selectedNotification: NotificationEntity(),
          notificationList:[]
      );
      final state2 = NotificationState(
          state_key: ValueKey(1),
          networkStatus: true,
          errorMessage: "",
          isNotificationItemClicked: true,
          selectedNotification: NotificationEntity(),
          notificationList:[]
      );

      // Act & Assert
      expect(state1.props, equals(state2.props));
      expect(state1, equals(state2));
    });

  });
}