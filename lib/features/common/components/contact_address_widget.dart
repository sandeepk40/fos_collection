import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../core/components/bottom_sheet_dropdown_widget.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../account/domain/entities/contact_address_entity.dart";
import "contact_address_list_widget.dart";

class ContactAddressWidget extends StatelessWidget {
  ContactAddressWidget(
      {super.key,
      this.addressEntity,
      this.contactAddressText,
      this.onTapAddAddress,
      required this.onSelectedContactAddress,
      this.isSmeAccount});

  final List<AddressEntity>? addressEntity;
  final String? contactAddressText;
  final Function(int selectedIndex) onSelectedContactAddress;
  final Function? onTapAddAddress;
  final bool? isSmeAccount;

  @override
  Widget build(BuildContext context) {
    return BottomSheetDropDownWidget(
      key: Key("bottomSheet_contact_address_widget"),
      helperText: (contactAddressText?.isNotEmpty ?? false)
          ? context.collectionCommonLocalization.chooseAddressText
          : "",
      valueText: contactAddressText,
      hintText: context.collectionCommonLocalization.chooseAddressText,
      isMandatoryField: true,
      openBottomSheet: () {
        _showBottomSheetAddress(context, addressEntity, isSmeAccount ?? false);
      },
    );
  }

  void _showBottomSheetAddress(BuildContext buildContext,
      List<AddressEntity>? listAdressEntity, bool isSmeAccount) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Constants.kSize16),
            topRight: Radius.circular(Constants.kSize16)),
      ),
      useSafeArea: true,
      isScrollControlled: true,
      context: buildContext,
      builder: (context) {
        return ContactAddressListWidget(
          key: Key("ContactAddressListWidget"),
          listAddressEntity: listAdressEntity,
          onTapAddressItem: (selectedIndex) {
            onSelectedContactAddress(selectedIndex);
          },
          isSmeAccount: isSmeAccount,
          onTapAddAddress: onTapAddAddress,
        );
      },
    );
  }
}
