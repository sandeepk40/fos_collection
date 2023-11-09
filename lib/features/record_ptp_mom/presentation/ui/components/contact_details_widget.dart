import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/record_ptp_mom/domain/entities/record_ptp_mom_address_entity.dart";

import "../../../../account_details/domain/entities/borrower_details_entity.dart";

class ContactDetailsWidget extends StatelessWidget {
  ContactEntity contactEntity;
  Function? onClickIcon;
  int itemIndex = 0;

  ContactDetailsWidget(
      {required this.contactEntity, this.onClickIcon, required this.itemIndex});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(
            FOSIcons.phone_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
          ),
          onPressed: () {
            onClickIcon?.call(itemIndex);
          },
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: Constants.kSize10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contactEntity.type.toString(),
                  style: AppFonts.georamaSemiBold16,
                ),
                SizedBox(height: Constants.kSize5),
                Text(
                  contactEntity.phoneNumber.toString(),
                  style: AppFonts.georamaRegular12,
                ),
                SizedBox(height: Constants.kSize5),
                !contactEntity.isNumberValid
                    ? Row(
                        children: [
                          Icon(FOSIcons.error_icon,
                              size: Constants.kSize16,
                              color: context.getColor(AppColor.primary_red)),
                          SizedBox(width: Constants.kSize10),
                          Text(
                            kWrongContactNumber,
                            style: AppFonts.georamaRegular12.copyWith(
                                color:
                                    context.getColor(AppColor.dark_error_red)),
                          ),
                        ],
                      )
                    : SizedBox()
              ],
            ),
          ),
        ),
        contactEntity.showOptionMenu
            ? Icon(FOSIcons.kebab_menu,
                size: Constants.kSize16,
                color: context.getColor(AppColor.primary_dark_black))
            : SizedBox(),
      ],
    );
  }

  Color getButtonFillColor(
      bool isSelected, bool isAddressValid, BuildContext context) {
    if (isSelected) {
      return context.getColor(AppColor.secondary_blue);
    }
    if (isAddressValid != null && !isAddressValid) {
      return context.getColor(AppColor.primary_light_grey1);
    }
    return context.getColor(AppColor.primary_black);
  }

  Color getButtonFocusColor(bool isAddressValid, BuildContext context) {
    if (isAddressValid != null && !isAddressValid) {
      return context.getColor(AppColor.primary_light_grey1);
    }
    return context.getColor(AppColor.primary_black);
  }
}
