import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";

class UnbatchedDepositionActions {
  UnbatchedDepositionActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }
}
