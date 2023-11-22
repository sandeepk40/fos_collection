import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";

class FcAddressDetailsWidget extends StatelessWidget {
  ContactAddressEntity recordPtpMomAddressEntity;
  Function? onClickIcon;
  int itemIndex = 0;

  FcAddressDetailsWidget(
      {required this.recordPtpMomAddressEntity,
      this.onClickIcon,
      required this.itemIndex});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      color: context.getColor(AppColor.primary_white),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            icon: Icon(
              //FOSIcons.place_black_24dp,
              FOSIcons.whatsapp_icon,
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
                    recordPtpMomAddressEntity.type ?? "",
                    style: AppFonts.georamaSemiBold16,
                  ),
                  SizedBox(height: Constants.kSize5),
                  Text(
                    recordPtpMomAddressEntity.address(),
                    style: AppFonts.georamaRegular12,
                  ),
                  SizedBox(height: Constants.kSize5),
                  /* NOTE: Uncomment it
                  !recordPtpMomAddressEntity.isAddressValid
                      ? Row(
                          children: [
                            Icon(FOSIcons.error_icon,
                                size: Constants.kSize16,
                                color: context.getColor(AppColor.primary_red)),
                            SizedBox(width: Constants.kSize10),
                            Text(
                              kAddressNotFound,
                              style: AppFonts.georamaRegular12.copyWith(
                                  color:
                                      context.getColor(AppColor.dark_error_red)),
                            ),
                          ],
                        )
                      : SizedBox()
                   */
                ],
              ),
            ),
          ),
          // NOTE: Use it later
          // recordPtpMomAddressEntity.showOptionMenu
          //     ? Icon(FOSIcons.kebab_menu,
          //         size: Constants.kSize16,
          //         color: context.getColor(AppColor.primary_dark_black))
          //     : SizedBox(),
        ],
      ),
    );
  }
}
