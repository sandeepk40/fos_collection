import "package:flutter/material.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/contacts_hpa_search/presentation/ui/contacts_hpa_search_screen.dart";
import "../../../../disposition/record_ptp/presentation/ui/record_ptp_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../account_details/presentation/ui/accounts_details_screen.dart";

class AllocatedAccountsActions {
  AllocatedAccountsActions();

  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> onBackTap(BuildContext context) async {
    Navigator.pop(context);
  }

  Future<void> openAddContactNumberScreen(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.contactsHpaSearchScreen),
          builder: (context) {
      return ContactsHpaSearchScreen(
        contactsHpaSearchType: ContactsHpaSearchType.contactNumber,
      );
    }));
  }

  Future<void> openAddAddressScreen(BuildContext context) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.contactsHpaSearchScreen),
          builder: (context) {
      return ContactsHpaSearchScreen(
        contactsHpaSearchType: ContactsHpaSearchType.contactAddress,
      );
    }));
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
          return AccountDetailsScreen(
              hpaNumber: loanAccountNumber,
              contactNumbers: contactNumberList ?? [],
              userName: userName,
              customerEmail: customerEmail ?? "",
              contactAddresses: contactAddressList ?? []);
        }));
  }

  Future<void> navigateToRecordPTP(String hpaNumber) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.recordPtpScreen),
          builder: (context) {
      return RecordPtpPage(hpaNumber: hpaNumber);
    }));
  }
}
