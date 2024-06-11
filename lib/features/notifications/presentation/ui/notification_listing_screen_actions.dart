import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../disposition/history/presentation/bloc/disposition_history_bloc.dart";
import "../../../disposition/history/presentation/ui/disposition_history_screen.dart";
import "../../../helpdesk/ticket_detail/presentation/ui/ticket_detail_screen.dart";

class NotificationListingScreenActions {
  NotificationListingScreenActions();

  Future<void> navigateToAccountDetailsScreen(
      {required String loanAccountNumber,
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

  Future<void> navigateToDispositionHistoryScreen(
      {required String loanAccountNumber}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (buildContext) {
      return BlocProvider(
        create: (buildContext) => DispositionHistoryBloc()
          ..add(IntialDataEvent(hpaNumber: loanAccountNumber ?? "")),
        child: DispositionHistoryScreen(),
      );
    }));
  }

  Future<void> navigateToAllocatedAccountsScreen(
      {required String loanAccountNumber}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return AllocatedAccountsPage(
          allocatedAccountsActions: AllocatedAccountsActions(),
          hpaNumbers: loanAccountNumber);
    }));
  }

  Future<void> navigateToHelpDeskScreen(
      {required String ticketId}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return TicketDetailScreen(ticketId: ticketId);
    }));
  }
}
