import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../core/collection_enums.dart";
import "../../../core/constants/app_colors.dart";
import "../../../core/entity/contact_number_entity.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../../accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../disposition/record_ptp/presentation/ui/components/fc_contact_details_widget.dart";

class ContactNumberListWidget extends StatelessWidget {
  final List<ContactNumberEntity>? listContactEntity;
  final ContactActionItemType? contactActionItemType;
  final bool showAddContact;
  final Function(ContactNumberEntity contactNumberEntity, int selectedIndex)?
      onTapContactItem;
  final bool? isContactVisible;
  final Function()? onTapAddNumber;
  final bool isUnverified;
  final bool isSmeAccount;
  final Function(ContactNumberEntity contactNumberEntity)? onVerify;

  const ContactNumberListWidget({
    super.key,
    this.contactActionItemType,
    required this.listContactEntity,
    required this.onTapContactItem,
    this.isContactVisible,
    this.onTapAddNumber,
    this.isUnverified = false,
    this.showAddContact = false,
    this.onVerify,
    this.isSmeAccount = false,
  });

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
                          isUnverified
                              ? "Unverified contact numbers"
                              : context.collectionCommonLocalization
                                  .selectAContactText,
                          style: AppFonts.georamaSemiBold16,
                        ),
                        SizedBox(height: Constants.kSize5),
                        Text(
                          context.collectionCommonLocalization.showAllContact,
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
                padding: const EdgeInsets.only(
                    top: Constants.kSize10, bottom: Constants.kSize10),
                child: Divider(
                  thickness: 1,
                  color: kLightGreyColor,
                ),
              ),
              Visibility(
                visible: showAddContact,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: Constants.kSize10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          FOSIcons.plus_icon,
                          size: Constants.kSize16,
                          color:
                              context.getColor(AppColor.primary_disabled_grey),
                          semanticLabel:
                              AllocatedAccountsConstants.kMenuIconLabel,
                        ),
                        onPressed: () {},
                      ),
                      Text(
                        context
                            .allocatedAccountLocalization.addContactNumberText,
                        style: AppFonts.georamaMedium14.copyWith(
                            color: context
                                .getColor(AppColor.primary_disabled_grey)),
                      ),
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: !isSmeAccount,
                child: Padding(
                  padding: EdgeInsets.only(
                      left: Constants.kSize6, bottom: Constants.kSize20),
                  child: GestureDetector(
                    onTap: isContactVisible ?? false
                        ? () => _onAddNewNumberTap(context)
                        : null, // Only enable tap when text is enabled
                    child: Row(
                      children: [
                        Icon(
                          Icons.add,
                          color: isContactVisible ?? false
                              ? context.getColor(AppColor.secondary_blue)
                              : context
                                  .getColor(AppColor.primary_disabled_grey),
                        ),
                        SizedBox(width: Constants.kSize4),
                        Text(context.collectionCommonLocalization.addContact,
                            style: isContactVisible ?? false
                                ? AppFonts.georamaRegular14
                                    .copyWith(color: AppColors.secondaryBlue)
                                : AppFonts.georamaDisabledRegular16),
                      ],
                    ),
                  ),
                ),
              ),
              ListView.separated(
                separatorBuilder: (BuildContext context, int index) {
                  return SizedBox();
                },
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    key: Key("k_contact_number_list_item_tapped"),
                    onTap: () {
                      _onContactNumberTap(index, context);
                    },
                    child: FcContactDetailsWidget(
                      itemIndex: index,
                      contactActionItemType: contactActionItemType,
                      contactEntity: listContactEntity![index],
                      onClickIcon: (index) {
                        _onContactNumberTap(index, context);
                      },
                      isUnverified: isUnverified,
                      onVerify: () => onVerify?.call(listContactEntity![index]),
                    ),
                  );
                },
                shrinkWrap: true,
                // physics: NeverScrollableScrollPhysics(),
                itemCount: listContactEntity?.length ?? 0,
              )
            ],
          ),
        ),
      ),
    );
  }

  // void _onVerifyTap() {}

  void _onContactNumberTap(int index, BuildContext buildContext) {
    onTapContactItem?.call(listContactEntity![index], index);
    Navigator.of(buildContext).pop();
  }

  void _onAddNewNumberTap(BuildContext buildContext) {
    onTapAddNumber?.call();
  }
}
