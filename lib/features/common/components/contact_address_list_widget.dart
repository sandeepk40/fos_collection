import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../core/constants/app_colors.dart";
import "../../../core/constants/app_constants.dart";
import "../../../core/entity/contact_number_entity.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../../../core/utils/common_utils.dart";
import "../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../account/domain/entities/contact_address_entity.dart";
import "../../disposition/record_ptp/presentation/ui/components/fc_address_details_widget.dart";
import "../add_address/presentation/ui/add_address_screen.dart";

class ContactAddressListWidget extends StatelessWidget {
  final List<AddressEntity>? listAddressEntity;
  final Function(int selectedIndex)? onTapAddressItem;
  final String? hpaNumber;
  final List<ContactNumberEntity>? contactNumbers;

  const ContactAddressListWidget(
      {super.key,
      required this.listAddressEntity,
      this.contactNumbers,
      this.onTapAddressItem,
      this.hpaNumber});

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
                          context
                              .collectionCommonLocalization.chooseAddressText,
                          style: AppFonts.georamaSemiBold16,
                        ),
                        SizedBox(height: Constants.kSize5),
                        Text(
                          context.collectionCommonLocalization
                              .showingAllAddressDetailsText,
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
                  child: FutureBuilder<bool>(
                      future: CommonUtils.getNetworkStatus(),
                      builder:
                          (BuildContext context, AsyncSnapshot<bool> snapshot) {
                        return InkWell(
                          onTap: () {
                            if ((snapshot.data ?? false) &&
                                listAddressEntity!.length < kMaxLength6) {
                              collectionGlobalNavigatorKey.currentState?.push(
                                MaterialPageRoute(
                                  builder: (context) => AddAddressScreen(
                                      phoneNumber:
                                          CommonUtils.getPrimaryContactNumber(
                                              contactNumbers ?? []),
                                      hpaNumber: hpaNumber ?? ""),
                                ),
                              );
                            }
                          },
                          child: Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  FOSIcons.plus_icon,
                                  size: Constants.kSize16,
                                  color: snapshot.data ?? false
                                      ? listAddressEntity!.length < 6
                                          ? context
                                              .getColor(AppColor.secondary_blue)
                                          : context.getColor(
                                              AppColor.primary_disabled_grey)
                                      : context.getColor(
                                          AppColor.primary_disabled_grey),
                                  semanticLabel:
                                      AllocatedAccountsConstants.kMenuIconLabel,
                                ),
                                onPressed: () {},
                              ),
                              Text(
                                context.collectionCommonLocalization
                                    .addNewAddressText,
                                style: AppFonts.georamaMedium14.copyWith(
                                  color: snapshot.data ?? false
                                      ? listAddressEntity!.length < 6
                                          ? context
                                              .getColor(AppColor.secondary_blue)
                                          : context.getColor(
                                              AppColor.primary_disabled_grey)
                                      : context.getColor(
                                          AppColor.primary_disabled_grey),
                                ),
                              ),
                            ],
                          ),
                        );
                      })),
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
                        recordPtpMomAddressEntity: listAddressEntity![index],
                        onClickIcon: (index) {
                          _onTapAdAddress(index, context);
                        },
                      ));
                },
                shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                itemCount: listAddressEntity?.length ?? 0,
              )
            ],
          ),
        ),
      ),
    );
  }

  void _onTapAdAddress(int index, BuildContext buildContext) {
    onTapAddressItem?.call(index);
    Navigator.of(buildContext).pop();
  }
}
