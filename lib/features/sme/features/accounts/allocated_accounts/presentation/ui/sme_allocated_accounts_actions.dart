import "package:flutter/material.dart";

import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_route.dart";
import "../../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../disposition/sme_record_ptp/presentation/ui/sme_record_ptp_screen.dart";
import "../../../account_details/presentation/ui/sme_accounts_details_screen.dart";

class SmeAllocatedAccountsActions {
  SmeAllocatedAccountsActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
        builder: (context) {
          return RaiseATicketScreen();
        }));
  }

  Future<void> onBackTap(BuildContext context) async {
    Navigator.pop(context);
  }

  Future<void> onCardTap(
      {required String loanAccountNumber,
      List<ContactNumberEntity>? contactNumberList,
      List<AddressEntity>? contactAddressList,
      String? userName,
      String? customerEmail,
      bool? legalInitiated}) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.accountDetails),
        builder: (context) {
          return SmeAccountDetailsScreen(
            hpaNumber: loanAccountNumber,
            // contactNumbers: contactNumberList ?? [],
            userName: userName,
            customerEmail: customerEmail ?? "",
            // contactAddresses: contactAddressList ?? []
          );
        }));
  }

  Future<void> navigateToRecordPTP(String hpaNumber) async {
    collectionGlobalNavigatorKey.currentState?.push(MaterialPageRoute(
        settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
        builder: (context) {
          return SmeRecordPtpPage(hpaNumber: hpaNumber);
        }));
  }
}
