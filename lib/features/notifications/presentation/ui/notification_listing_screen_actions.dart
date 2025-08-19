import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../accounts/linked_loan/presentation/ui/linked_loan_screen.dart";
import "../../../assigned_task/presentation/ui/assigned_task_screen.dart";
import "../../../deposition/pis_details/data/model/pis_details_request_model.dart";
import "../../../deposition/pis_details/presentation/bloc/pis_details_bloc.dart";
import "../../../deposition/pis_details/presentation/ui/pis_details_screen.dart";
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
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.dispositionHistoryScreen),
        builder: (buildContext) {
          return BlocProvider(
            create: (buildContext) => DispositionHistoryBloc()
              ..add(IntialDataEvent(hpaNumber: loanAccountNumber)),
            child: DispositionHistoryScreen(),
          );
        }));
  }

  Future<void> navigateToAllocatedAccountsScreen(
      {required String loanAccountNumber}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.allocatedAccountsScreen),
        builder: (context) {
          return AllocatedAccountsPage(
              allocatedAccountsActions: AllocatedAccountsActions(),
              hpaNumbers: loanAccountNumber);
        }));
  }

  Future<void> navigateToHelpDeskScreen({required String ticketId}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.ticketDetailScreen),
        builder: (context) {
          return TicketDetailScreen(ticketId: ticketId);
        }));
  }

  Future<void> navigateToLinkedLoanScreen(
      {required AccountDetailsEntity accountDetailsEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.linkedLoanScreen),
        builder: (context) =>
            LinkedLoanScreen(accountDetailsEntity: accountDetailsEntity),
      ),
    );
  }

  Future<void> navigateToLinkedLoanScreenWithPreSelectedValues(
      {required AccountDetailsEntity accountDetailsEntity,
      required String preSelectedSearch}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.linkedLoanScreen),
        builder: (context) => LinkedLoanScreen(
          accountDetailsEntity: accountDetailsEntity,
          preSelectedSearch: preSelectedSearch,
        ),
      ),
    );
  }

  Future<void> navigateToLinkedLoanScreenWithPreSelectedValuesList(
      {required AccountDetailsEntity accountDetailsEntity,
      required List<String> preSelectedCategories}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.linkedLoanScreen),
        builder: (context) => LinkedLoanScreen(
            accountDetailsEntity: accountDetailsEntity,
            preSelectedCategories: preSelectedCategories),
      ),
    );
  }

  Future<void> navigateToPISDetailsScreen({required String pisNumber}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.pISDetailsScreen),
        builder: (context) {
          return BlocProvider(
            create: (context) => PISDetailsBloc()
              ..add(
                GetPISDetailsEvent(
                  pisDetailsRequestModel:
                      PISDetailsRequestModel(payInSlipNo: pisNumber),
                ),
              ),
            child: PISDetailsScreen(isFromNotification: true),
          );
        },
      ),
    );
  }
}
