import "package:flutter/material.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_route.dart";
import "../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";

class PaymentScreenActions {
  PaymentScreenActions();

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> openRaiseTicketScreen(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> openAccountDetailsScreen(BuildContext context,
      {required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return AccountDetailsScreen(
            hpaNumber: allocatedAccountEntity.loanAccountNumber,
            contactNumbers: allocatedAccountEntity.contactNumberList ?? [],
            userName: allocatedAccountEntity.accountName,
            customerEmail: allocatedAccountEntity.customerEmail ?? "",
            contactAddresses: allocatedAccountEntity.addressEntity ?? [],
          );
        }));
  }

  Future<void> openRecordPtpScreen(BuildContext context,
      {bool? isSendPayment,
      bool? isCollectPayment,
      required AllocatedAccountEntity allocatedAccountEntity}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
          builder: (context) {
      return RecordPtpPage(
        hpaNumber: allocatedAccountEntity.loanAccountNumber,
        isAllocatedUser: allocatedAccountEntity.allocatedUser ?? true,
        isSendPaymentLinkStatus: isSendPayment,
        isCollectPaymentStatus: isCollectPayment,
      );
    }));
  }
}
