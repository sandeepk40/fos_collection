import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../helpdesk/presentation/ui/raise_a_ticket_screen.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";

class AllocatedAccountsActions {
  AllocatedAccountsActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    if(loggedInUserEmail?.isNotEmpty == true) {
      collectionGlobalNavigatorKey.currentState
          ?.push(MaterialPageRoute(builder: (context) {
        return RaiseATicketScreen();
      }));
    } else {
      CommonUtils.openHelpdeskUrl();
    }
  }

  Future<void> onBackTap(BuildContext context) async {
    Navigator.pop(context);
  }

  Future<void> onCardTap(String loanAccountNumber,
      List<ContactNumberEntity>? contactNumberList) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return AccountDetailsScreen(
            hpaNumber: loanAccountNumber,
            contactNumbers: contactNumberList ?? [],
          );
        }));
  }
}
