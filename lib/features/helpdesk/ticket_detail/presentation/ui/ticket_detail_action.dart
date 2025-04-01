import "package:flutter/material.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../helpdesk/presentation/ui/helpdesk_ticket_screen.dart";

class TicketDetailActions {
  TicketDetailActions();
  Future<void> onHelpDeskKebabMenuTap(BuildContext context,
      {required bool isBusiness}) async {
    if (collectionGlobalNavigatorKey.currentState == null) {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => RaiseATicketScreen(isBusiness: isBusiness)),
      );
    }

    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> onBackTap(BuildContext context) async {
    Navigator.pop(context);
  }

  Future<void> navigateToHelpDeskScreen() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return HelpDeskScreen();
    }));
  }
}
