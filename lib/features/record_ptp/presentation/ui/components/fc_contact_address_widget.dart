import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "fc_address_details_widget.dart";
import "../../../../account_details/domain/entities/contact_address_entity.dart";

class FcContactAddressWidget extends StatelessWidget {
  final List<AddressEntity>? listAdressEntity;
  final Function(AddressEntity contactAddressEntity)? onTapAddressItem;

  const FcContactAddressWidget(
      {super.key, required this.listAdressEntity, this.onTapAddressItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: context.getColor(AppColor.primary_white),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(Constants.kBorderRadius10),
              topLeft: Radius.circular(Constants.kBorderRadius10))),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(Constants.kPadding20),
          child: Wrap(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          kChooseAddress,
                          style: AppFonts.georamaSemiBold16,
                        ),
                        SizedBox(height: Constants.kSize5),
                        Text(
                          kShowingAllAddressDetails,
                          style: AppFonts.georamaRegular12,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      FOSIcons.close,
                      color: context.getColor(AppColor.primary_dark_grey),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: Constants.kSize10),
                child: Divider(
                  thickness: 1,
                  color: kLightGreyColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: Constants.kSize10, bottom: Constants.kSize10),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        FOSIcons.plus_icon,
                        size: Constants.kSize16,
                        color: context.getColor(AppColor.primary_disabled_grey),
                        semanticLabel:
                            AllocatedAccountsConstants.kMenuIconLabel,
                      ),
                      onPressed: () {},
                    ),
                    Text(
                      kAddNewAddress,
                      style: AppFonts.georamaMedium14.copyWith(
                          color:
                              context.getColor(AppColor.primary_disabled_grey)),
                    ),
                  ],
                ),
              ),
              ListView.separated(
                separatorBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(Constants.kSize10),
                    child: Divider(
                      thickness: Constants.kSize1_2,
                      color: kLightGreyColor,
                    ),
                  );
                },
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return GestureDetector(
                      onTap: () {
                        _onTapAdAddress(index, context);
                      },
                      child: FcAddressDetailsWidget(
                        itemIndex: index,
                        recordPtpMomAddressEntity: listAdressEntity![index],
                        onClickIcon: (index) {
                          _onTapAdAddress(index, context);
                        },
                      ));
                },
                shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                itemCount: listAdressEntity?.length ?? 0,
              )
            ],
          ),
        ),
      ),
    );
  }

  void _onTapAdAddress(int index, BuildContext buildContext) {
    onTapAddressItem?.call(listAdressEntity![index]);
    Navigator.of(buildContext).pop();
  }
}
