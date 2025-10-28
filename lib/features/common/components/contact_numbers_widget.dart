import "package:dls/assets/constants.dart";
import "package:dls/assets/json_key.dart";
import "package:flutter/material.dart";
import "../../../core/components/bottom_sheet_dropdown_widget.dart";
import "../../../core/entity/contact_number_entity.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../../../core/extensions/string_extensions.dart";
import "contact_number_list_widget.dart";

class ContactNumbersWidget extends StatelessWidget {
  ContactNumbersWidget({
    super.key,
    this.contactNumberList,
    this.contactNumberText,
    required this.onSelectedContactNumber,
    this.isContactVisible,
    this.onSelectedNewNumber,
    this.hintText,
    this.isContactNumberMasked,
    this.showAddContact,
    this.isUnverified = false,
    this.onVerify,
    this.jsonKey,
    this.isSmeAccount,
  });

  final List<ContactNumberEntity>? contactNumberList;
  final String? contactNumberText;
  final String? hintText;
  final bool? showAddContact;
  final Function(int selectedIndex) onSelectedContactNumber;
  final Function()? onSelectedNewNumber;
  final bool? isContactVisible;
  final bool? isContactNumberMasked;
  final bool isUnverified;
  final Function(ContactNumberEntity contactNumberEntity)? onVerify;
  final String? jsonKey;
  final bool? isSmeAccount;

  List<ContactNumberEntity>? getContactNumber({
    required List<ContactNumberEntity> contactNumberList,
    required bool isUnverified,
  }) {
    if (contactNumberList.isEmpty) {
      return contactNumberList;
    }
    if (isContactNumberMasked == true) {
      for (var value in contactNumberList) {
        value.isMobileMasked = true;
      }
    }
    if (isUnverified) {
      return contactNumberList
          .where((element) => element.isUnverified ?? false)
          .toList();
    } else {
      return contactNumberList
          .where((element) => !(element.isUnverified ?? false))
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetDropDownWidget(
      hasError: (contactNumberText?.isNotEmpty ?? false) &&
          isUnverified &&
          jsonKey != JsonKey.paymentMobileNumber.name,
      errorText: (contactNumberText?.isNotEmpty ?? false)
          ? "No communications will be triggered without verification"
          : null,
      helperText: (contactNumberText?.isNotEmpty ?? false)
          ? hintText ?? context.collectionCommonLocalization.selectAContactText
          : "",
      valueText: (isContactNumberMasked ?? false)
          ? contactNumberText?.maskContactNumber()
          : contactNumberText,
      hintText:
          hintText ?? context.collectionCommonLocalization.selectAContactText,
      isMandatoryField: true,
      openBottomSheet: () {
        _showBottomSheetContact(
          context,
          getContactNumber(
            contactNumberList: contactNumberList ?? [],
            isUnverified: isUnverified,
          ),
          showAddContact ?? false,
          isContactVisible ?? false,
          isSmeAccount ?? false,
        );
      },
    );
  }

  void _showBottomSheetContact(
      BuildContext buildContext,
      List<ContactNumberEntity>? listContactsEntity,
      bool showAddContact,
      bool isContactVisible,
      bool isSmeAccount) {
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
        return ContactNumberListWidget(
          isUnverified: isUnverified,
          isContactVisible: isContactVisible,
          showAddContact: showAddContact,
          isSmeAccount: isSmeAccount,
          listContactEntity: listContactsEntity,
          onTapContactItem: (contactNumberEntity, index) {
            onSelectedContactNumber(index);
          },
          onTapAddNumber: () {
            Navigator.pop(context);
            onSelectedNewNumber?.call();
          },
          onVerify: onVerify,
        );
      },
    );
  }
}
