import "package:flutter/material.dart";
import "package:fos_collection/features/helpdesk/presentation/ui/raise_a_ticket_screen.dart";

import "../../../../../core/utils/common_utils.dart";
import "../../../../core/constants/app_constants.dart";

class RaiseHelpDeskMenuItemAction {
  RaiseHelpDeskMenuItemAction();

  Future<void> onHelpDeskKebabMenuTap(String? userEmailAddress) async {
    if(userEmailAddress?.isNotEmpty == true){
      collectionGlobalNavigatorKey.currentState
          ?.push(MaterialPageRoute(builder: (context) {
        return RaiseATicketScreen();
      }));
    } else {
      CommonUtils.openHelpdeskUrl();
    }
  }

}