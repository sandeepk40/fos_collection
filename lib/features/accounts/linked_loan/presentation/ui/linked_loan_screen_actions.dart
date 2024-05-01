
import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";

class LinkedLoanScreenActions {
  LinkedLoanScreenActions();

  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber) async {
    Navigator.pop(context);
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