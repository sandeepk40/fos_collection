import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../domain/entities/record_ptp_enums.dart";
import "../../bloc/record_ptp_bloc.dart";
import "fc_contact_address_widget.dart";
import "fc_text_field_widget.dart";

class ContactAddressWidget extends StatelessWidget {
  ContactAddressWidget({super.key, required this.state});
//TODO - BALA WHY you are initializing TextEditingController its not getting dispose
  final TextEditingController chooseAddressTextController =
      TextEditingController();
  final RecordPtpDataState state;

  @override
  Widget build(BuildContext context) {
    chooseAddressTextController.text = state.contactAddressText!;
    return GestureDetector(
      onTap: () {
        _showBottomSheetAddress(
            context, state.allocatedAccountEntity?.addressEntity);
      },
      child: FcTextField(
        disabledBackgroundWhite: true,
        isMandatory: true,
        labelText: kChooseAddress,
        hintText: "",
        editEnabled: false,
        textEditingController: chooseAddressTextController,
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

  void _showBottomSheetAddress(
      BuildContext buildContext, List<AddressEntity>? listAdressEntity) {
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
        return FcContactAddressWidget(
          listAddressEntity: listAdressEntity,
          onTapAddressItem: (selectedIndex) {
            buildContext.read<RecordPtpBloc>().add(
                  RecordPtpFieldChangeEvent(
                    selectField: RecordPtpFieldSelect.address,
                    selectedAddressIndex: selectedIndex,
                  ),
                );
          },
        );
      },
    );
  }
}
