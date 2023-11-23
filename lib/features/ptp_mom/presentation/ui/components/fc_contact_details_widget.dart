import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "../../../../account_details/domain/entities/contact_number_entity.dart";

class FcContactDetailsWidget extends StatelessWidget {
  ContactNumberEntity contactEntity;
  Function? onClickIcon;
  int itemIndex = 0;

  FcContactDetailsWidget(
      {required this.contactEntity, this.onClickIcon, required this.itemIndex});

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
                        contactEntity.contactTypeName().toString(),
                        style: AppFonts.georamaRegular12,
                      ),
                      SizedBox(height: Constants.kSize8),
                      Text(
                        contactEntity.phoneNumber.toString(),
                        style: AppFonts.georamaSemiBold16,
                      ),
                      SizedBox(height: Constants.kSize5),
                      /* NOTE: Uncomment it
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
                          : SizedBox(),
                       */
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
