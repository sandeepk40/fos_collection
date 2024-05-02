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
import "../../../locate_map/domain/entities/locate_map_address.dart";
import "../../domain/entities/add_address_enums.dart";
import "../bloc/add_address_bloc.dart";
import '../../../locate_map/presentation/ui/locate_on_map_screen.dart';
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

  Future<void> openLocateOnMap(
      BuildContext context, double? latitude, double? longitude) async {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (context) {
      return LocateOnMapScreen(
        latitude: latitude,
        longitude: longitude,
      );
    })).then((locateMapAddress) {
      if (locateMapAddress != null) {
        LocateMapAddress address = locateMapAddress;
        BlocProvider.of<AddAddressBloc>(context).add(LocateFromMapEvent(
            city: address.city ?? "",
            district: address.district ?? "",
            state: address.state ?? "",
            latitude: address.latitude ?? 0,
            longitude: address.longitude ?? 0,
            addressLine1: address.addressLine1 ?? "",
            addressLine2: address.addressLine2 ?? "",
            addressLine3: address.addressLine3 ?? "",
            fullAddress: address.fullAddress ?? "",
            pinCode: address.pinCode ?? ""));
      }
    });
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

  Future<void> updateCityEvent(
      {required String cityName,
      required String pinCode,
      required BuildContext context}) async {
    BlocProvider.of<AddAddressBloc>(context).add(
      UpdateCityEvent(cityName: cityName, pinCode: pinCode),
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
