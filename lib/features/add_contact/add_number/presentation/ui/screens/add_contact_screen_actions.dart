import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../verify_number/presentation/ui/screens/otp_screen_add_contact.dart";

class AddContactScreenActions {
  AddContactScreenActions();

  Future<void> onBackButtonTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> openRaiseTicketScreen() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.raiseATicketScreen),
          builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> openOtpVerifictaionAddContactScreen(
      {required String hpaNumber,
      required String primaryMobileNumber,
      required AddressEntity? primaryAddressEntity,
      required List<ContactNumberEntity>? contactNumberEntity,
      required String mobileNumber,
      AddContactNumberOperations? addContactNumberOperations}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.otpForAddContactScreen),
          builder: (context) {
      return OtpForAddContactScreen(
        contactNumberEntity: contactNumberEntity,
        primaryAddressEntity: primaryAddressEntity,
        hpaNumber: hpaNumber,
        primaryMobileNumber: primaryMobileNumber,
        mobileNumber: mobileNumber,
        isUnverified: false,
        verify: false,
        addContactNumberOperations: addContactNumberOperations,
      );
    })).then((isContactAdded) => {
              if (isContactAdded != null)
                {collectionGlobalNavigatorKey.currentState?.pop(isContactAdded)}
            });
  }
}
