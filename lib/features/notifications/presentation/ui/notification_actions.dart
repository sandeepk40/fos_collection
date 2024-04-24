import "package:flutter/material.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../helpdesk/ticket_detail/presentation/ui/ticket_detail_screen.dart";
import "../../domain/entities/notification_entity.dart";

class NotificationActions {
  NotificationActions();
  Future<void> onTapNotificationCard(NotificationEntity item) async {
    switch (item.notificationType) {
      case kAllocatedAccountsNotificationType:
        collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return AllocatedAccountsPage(
              allocatedAccountsActions: AllocatedAccountsActions(),
              hpaNumbers: item.loanAccounts?.join(",") ?? "");
        }));
        break;
      case kHelpdeskNotificationType:
        collectionGlobalNavigatorKey.currentState
            ?.push(MaterialPageRoute(builder: (context) {
          return TicketDetailScreen(ticketId: item.ticketid ?? "");
        }));
        break;
      case kCCReferredNotificationType:
    }
  }
}
