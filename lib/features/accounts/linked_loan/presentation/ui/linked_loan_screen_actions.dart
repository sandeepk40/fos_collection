import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";

class LinkedLoanScreenActions {
  Future<void> navigateToAccountDetailScreen(BuildContext context,
      {String? hpaNumber,
      List<ContactNumberEntity>? contactNumbers,
      String? userName}) async {
    collectionGlobalNavigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) {
          return AccountDetailsScreen(
            hpaNumber: hpaNumber ?? "",
            contactNumbers: contactNumbers ?? [],
            userName: userName,
            customerEmail: "",
            contactAddresses: [],
          );
        },
      ),
    );
  }

  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RecordPtpPage(
        hpaNumber: hpaNumber ?? "",
        isAllocatedUser: false,
      );
    }));
  }

  Future<void> onPaymentButtonTap(
      BuildContext context, String? hpaNumber) async {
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
