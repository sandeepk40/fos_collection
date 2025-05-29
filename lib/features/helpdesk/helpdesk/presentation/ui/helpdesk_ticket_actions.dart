import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../ticket_detail/presentation/ui/ticket_detail_screen.dart";

class HelpdeskActions {
  HelpdeskActions();

  Future<void> onHelpDeskKebabMenuTap(BuildContext context,
      {required bool isBusiness}) async {
    if (collectionGlobalNavigatorKey.currentState == null) {
      Navigator.push(
        context,
        MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
            builder: (context) => RaiseATicketScreen(isBusiness: isBusiness)),
      );
    }

    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> navigateToTicketDetail(BuildContext context, String ticketId,
      {required bool isBusiness}) async {
    if (collectionGlobalNavigatorKey.currentState == null) {
      Navigator.push(
        context,
        MaterialPageRoute(
            settings: RouteSettings(name: AppRouteNames.ticketDetailScreen),
            builder: (context) => TicketDetailScreen(
                ticketId: ticketId, isBussiness: isBusiness)),
      );
    }
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
           settings: RouteSettings(name: AppRouteNames.ticketDetailScreen),
          builder: (context) {
      return TicketDetailScreen(ticketId: ticketId, isBussiness: isBusiness);
    }));
  }
}
