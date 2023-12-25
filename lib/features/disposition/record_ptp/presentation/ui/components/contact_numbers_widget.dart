
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "fc_contact_mobile_widget.dart";
import "fc_text_field_widget.dart";

class ContactNumbersWidget extends StatelessWidget {
  ContactNumbersWidget({super.key, required this.state});
  final TextEditingController chooseContactTextController =
  TextEditingController();
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    chooseContactTextController.text = state.contactNumberText!;

    return GestureDetector(
      onTap: () {
        _showBottomSheetContact(
            context, state.allocatedAccountEntity?.contactNumberList);
      },
      child: FcTextField(
        isMandatory: true,
        labelText: kChooseContactNumber,
        hintText: "",
        readOnly: true,
        disabledBackgroundWhite: true,
        editEnabled: false,
        textEditingController: chooseContactTextController,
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
            buildContext.read<RecordPtpBloc>().add(
              RecordPtpFieldChangeEvent(
                selectField: RecordPtpFieldSelect.contact,
                selectedContactNumberIndex: index,
              ),
            );
          },
        );
      },
    );
  }
}