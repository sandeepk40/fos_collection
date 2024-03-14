import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "package:fos_collection/features/helpdesk/data/model/raise_a_ticket_data.dart";
import "package:fos_collection/features/helpdesk/presentation/bloc/helpdesk_create_ticket_bloc.dart";

void main() {
  group("HelpdeskStateTest", () {
    test("copyWith should create a new instance with updated values", () {
      // Arrange
      final originalState = HelpDeskLoadedState(
        state_key: ValueKey(1),
        data: RaiseATicketData(),
        status: HelpDeskCreateTicketStatus.loading,
        alert: null,
        isShowLoader: false,
        isReset: false,
      );

      // Act
      final updatedState = originalState.copyWith(
        state_key: ValueKey(1),
        data: RaiseATicketData(),
        status: HelpDeskCreateTicketStatus.success,
        alert: null,
        isShowLoader: true,
        isReset: true,
      );

      // Assert
      expect(updatedState.status, equals(HelpDeskCreateTicketStatus.success));
      expect(updatedState.state_key, equals(ValueKey(1)));
      expect(updatedState.data, equals(RaiseATicketData()));
      expect(updatedState.isShowLoader, equals(true));
      expect(updatedState.isReset, equals(true));
      expect(updatedState.alert, isNull);
    });

    test("props should reflect equality correctly", () {
      // Arrange
      final state1 = HelpDeskLoadedState(
        state_key: ValueKey(1),
        data: RaiseATicketData(),
        status: HelpDeskCreateTicketStatus.loading,
        alert: null,
        isShowLoader: false,
        isReset: false,
      );
      final state2 = HelpDeskLoadedState(
        state_key: ValueKey(1),
        data: RaiseATicketData(),
        status: HelpDeskCreateTicketStatus.loading,
        alert: null,
        isShowLoader: false,
        isReset: false,
      );

      // Act & Assert
      expect(state1.props, equals(state2.props));
      expect(state1, equals(state2));
    });
  });
}
