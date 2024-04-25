import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../helpdesk/raise_ticket/presentation/ui/raise_a_ticket_screen.dart";
import "../../../../widgets/custom_dialog_box_widget.dart";
import "../../../account/domain/entities/contact_address_entity.dart";
import "../../domain/entities/add_address_enums.dart";
import "../bloc/add_address_bloc.dart";
import "locate_on_map_screen.dart";
import "add_address_screen.dart";

class AddAddressScreenActions {
  AddAddressScreenActions();

  Future<void> onBackButtonTap() async {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  Future<void> openAddAddressScreen(List<AddressEntity>? addressEntity,
      List<ContactNumberEntity>? contactNumberList, String? hpaNumber) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return AddAddressScreen(
        addressType: CommonUtils.getAddressTypeNotAdded(addressEntity ?? []),
        phoneNumber:
            CommonUtils.getPrimaryContactNumber(contactNumberList ?? []),
        hpaNumber: hpaNumber ?? "",
      );
    }));
  }

  Future<void> openRaiseTicketScreen() async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return RaiseATicketScreen();
    }));
  }

  Future<void> openLocateOnMap({Function? addressSelected}) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return LocateOnMapScreen();
    })).then((addressSelected) {});
  }

  Future<void> updatePinCodeEvent(
      {required String pinCode,
      required BuildContext context,
      required bool isPinCodeSelect,
      required bool isPincodeError}) async {
    BlocProvider.of<AddAddressBloc>(context).add(
      UpdatePinCodeEvent(
          pinCode: pinCode,
          isPinCodeSelected: isPinCodeSelect,
          pinCodeError: isPincodeError),
    );
  }

  Future<void> updateFieldValueEvent(String value, BuildContext context,
      AddAddressFields addAddressFields) async {
    BlocProvider.of<AddAddressBloc>(context).add(
      UpdateFieldDataEvent(addAddressFields: addAddressFields, value: value),
    );
  }

  Future<void> submitButtonClick(
      {required BuildContext context,
      required String hpaNumber,
      required String addressType,
      required String phoneNumber}) async {
    BlocProvider.of<AddAddressBloc>(context).add(
      SubmitButtonEvent(
          hpaNumber: hpaNumber,
          phoneNumber: phoneNumber,
          addressType: addressType),
    );
  }

  Future<void> showPopUpAddressSaved(BuildContext context,
      {required bool isAddressUpdated}) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          title: context.dispositionAndDepositionLocalization.alertText,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.collectionCommonLocalization.newAddressAdded,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.okText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop(isAddressUpdated);
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop(isAddressUpdated);
          },
        );
      },
      barrierDismissible: false,
    );
  }

  Future<void> showPopUpOnBackPress(BuildContext context) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          title: context.dispositionAndDepositionLocalization.alertText,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.collectionCommonLocalization.youHaveUnSavedInfo,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle:
              context.dispositionAndDepositionLocalization.okText,
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            onBackButtonTap();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }
}
