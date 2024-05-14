import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../verify_number/presentation/ui/screens/otp_screen_add_contact.dart";

class AddContactScreenActions {
  AddContactScreenActions();

  Future<void> onBackButtonTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> openRaiseTicketScreen() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> openOtpVerifictaionAddContactScreen(
      {required String hpaNumber,
      required String primaryMobileNumber,
      required String mobileNumber}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return OtpForAddContactScreen(
          hpaNumber: hpaNumber,
          primaryMobileNumber: primaryMobileNumber,
          mobileNumber: mobileNumber);
    }));
  }
}
