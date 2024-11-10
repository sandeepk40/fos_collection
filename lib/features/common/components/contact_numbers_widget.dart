import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../core/components/bottom_sheet_dropdown_widget.dart";
import "../../../core/entity/contact_number_entity.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../../../core/extensions/string_extensions.dart";
import "contact_number_list_widget.dart";

class ContactNumbersWidget extends StatelessWidget {
  ContactNumbersWidget(
      {super.key,
      this.contactNumberList,
      this.contactNumberText,
      required this.onSelectedContactNumber,
      this.isContactVisible,
      this.onSelectedNewNumber,
      this.hintText,
      this.isContactNumberMasked,
      this.showAddContact});

  final List<ContactNumberEntity>? contactNumberList;
  final String? contactNumberText;
  final String? hintText;
  final bool? showAddContact;
  final Function(int selectedIndex) onSelectedContactNumber;
  final Function()? onSelectedNewNumber;
  final bool? isContactVisible;
  final bool? isContactNumberMasked;

  List<ContactNumberEntity>? getContactNumber(
      {required List<ContactNumberEntity> contactNumberList}) {
    if (contactNumberList.isEmpty) {
      return contactNumberList;
    }
    if (isContactNumberMasked == true) {
      for (var value in contactNumberList) {
        value.isMobileMasked = true;
      }
    }
    return contactNumberList;
  }


  @override
  Widget build(BuildContext context) {
    return BottomSheetDropDownWidget(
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
            getContactNumber(contactNumberList: contactNumberList ?? []),
            showAddContact ?? false,
            isContactVisible ?? false);
      },
    );
  }

  void _showBottomSheetContact(
      BuildContext buildContext,
      List<ContactNumberEntity>? listContactsEntity,
      bool showAddContact,
      bool isContactVisible) {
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
          isContactVisible: isContactVisible,
          showAddContact: showAddContact,
          listContactEntity: listContactsEntity,
          onTapContactItem: (contactNumberEntity, index) {
            onSelectedContactNumber(index);
          },
          onTapAddNumber: () {
            Navigator.pop(context);
            onSelectedNewNumber?.call();
          },
        );
      },
    );
  }
}
