import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/helpdesk/ticket_detail/presentation/ui/ticket_detail_action.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

class MockTicketDetailActions extends Mock implements TicketDetailActions {
  @override
  Future<void> onHelpDeskKebabMenuTap(BuildContext context,
      {required bool isBusiness}) async {}

  @override
  Future<void> onBackTap(BuildContext context) async {}

  @override
  Future<void> navigateToHelpDeskScreen() async {
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }
}
