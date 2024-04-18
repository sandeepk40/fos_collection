import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";

class RemoveErrorReceiptsActions {
  RemoveErrorReceiptsActions();
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onBackButtonTap({bool reloadPage = false}) {
    collectionGlobalNavigatorKey.currentState?.pop(reloadPage);
  }
}
