import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../core/components/bottom_sheet_dropdown_widget.dart";
import "../../../core/constants/app_strings.dart";
import "../../../core/entity/contact_number_entity.dart";
import "contact_number_list_widget.dart";

class ContactNumbersWidget extends StatelessWidget {
  ContactNumbersWidget(
      {super.key,
      this.contactNumberList,
      this.contactNumberText,
      required this.onSelectedContactNumber});

  final List<ContactNumberEntity>? contactNumberList;
  final String? contactNumberText;
  final Function(int selectedIndex) onSelectedContactNumber;
  @override
  Widget build(BuildContext context) {
    return BottomSheetDropDownWidget(
      helperText:
          (contactNumberText?.isNotEmpty ?? false) ? kChooseContactNumber : "",
      valueText: contactNumberText,
      hintText: kChooseContactNumber,
      isMandatoryField: true,
      openBottomSheet: () {
        _showBottomSheetContact(context, contactNumberList ?? []);
      },
    );
  }

  void _showBottomSheetContact(BuildContext buildContext,
      List<ContactNumberEntity>? listContactsEntity) {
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
          listContactEntity: listContactsEntity,
          onTapContactItem: (contactNumberEntity, index) {
            onSelectedContactNumber(index);
          },
        );
      },
    );
  }
}
