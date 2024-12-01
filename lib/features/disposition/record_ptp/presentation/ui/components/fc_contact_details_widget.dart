import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/constants/app_colors.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";

class FcContactDetailsWidget extends StatelessWidget {
  final ContactNumberEntity contactEntity;
  final Function? onClickIcon;
  final int itemIndex;
  final ContactActionItemType? contactActionItemType;

  FcContactDetailsWidget(
      {required this.contactEntity,
      this.onClickIcon,
      required this.itemIndex,
      this.contactActionItemType});

  Icon getContactIcon(
      BuildContext context, ContactActionItemType contactActionItemType) {
    if (ContactActionItemType.whatsApp.name == contactActionItemType.name) {
      return Icon(
          key: key,
          FOSIcons.whatsapp_icon,
          size: Constants.kSize20,
          color: context.getColor(AppColor.primary_dark_grey));
    } else if (ContactActionItemType.sms.name == contactActionItemType.name) {
      return Icon(
          key: key,
          FOSIcons.sms,
          size: Constants.kSize20,
          color: context.getColor(AppColor.primary_dark_grey));
    }
    return Icon(
        key: key,
        FOSIcons.phone_icon,
        size: Constants.kSize20,
        color: context.getColor(AppColor.primary_dark_grey));
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      color: context.getColor(AppColor.primary_white),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: getContactIcon(context,
                    contactActionItemType ?? ContactActionItemType.call),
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
                        contactEntity.contactTypeName(),
                        style: AppFonts.georamaRegular12,
                      ),
                      SizedBox(height: Constants.kSize8),
                      Text(
                        (contactEntity.isMobileMasked ?? false)
                            ? CommonUtils.getMaskedNumber(
                                contactEntity.phoneNumber ?? "")
                            : contactEntity.phoneNumber.toString(),
                        style: AppFonts.georamaSemiBold16,
                      ),
                      SizedBox(height: Constants.kSize5),
                      contactEntity.isInvalidContactNumber ?? false
                          ? Row(
                              children: [
                                Icon(FOSIcons.error_icon,
                                    size: Constants.kSize16,
                                    color:
                                        context.getColor(AppColor.primary_red)),
                                SizedBox(width: Constants.kSize10),
                                Text(
                                  context.dispositionAndDepositionLocalization
                                      .wrongContactNumberText,
                                  style: AppFonts.georamaRegular12.copyWith(
                                      color: context
                                          .getColor(AppColor.dark_error_red)),
                                ),
                              ],
                            )
                          : SizedBox(),
                    ],
                  ),
                ),
              ),
              // NOTE: Uncomment it
              // contactEntity.showOptionMenu
              //     ? Icon(FOSIcons.kebab_menu,
              //         size: Constants.kSize16,
              //         color: context.getColor(AppColor.primary_dark_black))
              //     : SizedBox(),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(Constants.kSize10),
            child: Divider(
              thickness: Constants.kSize1_2,
              color: kLightGreyColor,
            ),
          )
        ],
      ),
    );
  }
}
