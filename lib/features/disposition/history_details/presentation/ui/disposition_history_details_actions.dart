import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";

class DispositionHistoryDetailsActions {
  DispositionHistoryDetailsActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  void onTapRaiseTicketScreen() {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }
}
