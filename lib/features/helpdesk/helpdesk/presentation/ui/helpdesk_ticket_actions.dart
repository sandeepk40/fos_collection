import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../ticket_detail/presentation/ui/ticket_detail_screen.dart";

class HelpdeskActions {
  HelpdeskActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> onBackTap(BuildContext context) async {
    Navigator.pop(context);
  }

  Future<void> navigateToTicketDetail(String ticketId) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return TicketDetailScreen(ticketId: ticketId);
    }));
  }
}
