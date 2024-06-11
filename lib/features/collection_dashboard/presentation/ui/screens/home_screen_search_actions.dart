import "package:flutter/material.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../accounts/account_details/presentation/ui/accounts_details_screen.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";

class HomeScreenSearchActions {
  HomeScreenSearchActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber) async {
    Navigator.pop(context);
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return AccountDetailsScreen(
          hpaNumber: hpaNumber ?? "",
          contactNumbers: [],
          customerEmail: "",
          contactAddresses: []);
      return RecordPtpPage(
        hpaNumber: hpaNumber ?? "",
        isAllocatedUser: false,
      );
    }));
  }

  Future<void> onPaymentButtonTap(
      BuildContext context, String? hpaNumber) async {
    Navigator.pop(context);
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) {
          return RecordPtpPage(
              hpaNumber: hpaNumber ?? "",
              isAllocatedUser: false,
              isSendPaymentLinkStatus: false,
              isCollectPaymentStatus: true);
        },
      ),
    );
  }
}
