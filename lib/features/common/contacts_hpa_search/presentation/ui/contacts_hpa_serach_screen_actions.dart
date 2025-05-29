import "package:flutter/material.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_route.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../add_contact/add_number/presentation/ui/screens/add_contact_screen.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../account/domain/entities/contact_address_entity.dart";
import "../../../add_address/presentation/ui/add_address_screen.dart";

class ContactsHpaSearchScreenActions {
  ContactsHpaSearchScreenActions();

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

  Future<void> openAddContactScreen(
      List<ContactNumberEntity>? contactNumberList,
      List<AddressEntity>? addressEntityList,
      String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.addContactScreen),
          builder: (context) {
      return AddContactScreen(
          primaryAddressEntity:
              CommonUtils.getPrimaryAddress(addressEntityList ?? []),
          hpaNumber: hpaNumber ?? "",
          contactNumberList: contactNumberList);
    }));
  }

  Future<void> openAddAddressScreen(
      List<AddressEntity>? addressEntity,
      List<ContactNumberEntity>? contactNumberList,
      String? hpaNumber,
      String? clusterId,
      String? email) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(
          settings: RouteSettings(name: AppRouteNames.addAddressScreen),
          builder: (context) {
      return AddAddressScreen(
        addressType: CommonUtils.getAddressTypeNotAdded(addressEntity ?? []),
        phoneNumber:
            CommonUtils.getPrimaryContactNumber(contactNumberList ?? []),
        hpaNumber: hpaNumber ?? "",
        clusterId: clusterId ?? "",
        email: email ?? "",
      );
    }));
  }
}
