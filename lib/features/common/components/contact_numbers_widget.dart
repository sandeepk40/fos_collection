import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import '../../../core/constants/app_strings.dart';
import '../../../core/entity/contact_number_entity.dart';
import '../../allocated_accounts/allocated_accounts_constants.dart';
import '../../disposition/record_ptp/domain/entities/record_ptp_enums.dart';
import '../../disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart';
import '../../disposition/record_ptp/presentation/ui/components/fc_contact_mobile_widget.dart';
import '../../disposition/record_ptp/presentation/ui/components/fc_text_field_widget.dart';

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
    return GestureDetector(
      onTap: () {
        _showBottomSheetContact(context, contactNumberList ?? []);
      },
      //TODO - BALA - We don't FcTextField, use a label for this
      child: FcTextField(
        isMandatory: true,
        labelText: kChooseContactNumber,
        hintText: "",
        readOnly: true,
        disabledBackgroundWhite: true,
        editEnabled: false,
        textValue: contactNumberText ?? "",
        trailingIcon: IconButton(
          icon: Icon(
            FOSIcons.drop_down_down_arrow,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
          ),
          onPressed: () {},
        ),
      ),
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
        return FcContactMobileWidget(
          listContactEntity: listContactsEntity,
          onTapContactItem: (contactNumberEntity, index) {
            onSelectedContactNumber(index);
          },
        );
      },
    );
  }
}
