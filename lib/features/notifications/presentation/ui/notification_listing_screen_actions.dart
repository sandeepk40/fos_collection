import "package:flutter/material.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";

class NotificationListingScreenActions {
  NotificationListingScreenActions();

  Future<void> navigateToAccountDetailsScreen({required String loanAccountNumber,
      bool paymentHistoryExpand = false}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return AccountDetailsScreen(
              hpaNumber: loanAccountNumber,
              contactNumbers: [],
              userName: "",
              customerEmail: "",
              contactAddresses: [],
              paymentHistoryExpand: paymentHistoryExpand);
        }));
  }
}
