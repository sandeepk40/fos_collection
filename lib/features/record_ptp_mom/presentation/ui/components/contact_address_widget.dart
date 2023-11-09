import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/record_ptp_mom/domain/entities/record_ptp_mom_address_entity.dart";
import "package:fos_collection/features/record_ptp_mom/presentation/ui/components/address_details_widget.dart";

import "../../../../account_details/domain/entities/borrower_details_entity.dart";

class ContactAddressWidget extends StatefulWidget {
  final List<AddressEntity> listAdressEntity;
  final Function? onAddressSelection;

  const ContactAddressWidget(
      {super.key, required this.listAdressEntity, this.onAddressSelection});

  @override
  State<ContactAddressWidget> createState() =>
      _RecordPtpMomAddressWidgetState();
}

class _RecordPtpMomAddressWidgetState extends State<ContactAddressWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                    FOSIcons.accordion_down_arrow,
                    size: Constants.kSize16,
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
                      semanticLabel: AllocatedAccountsConstants.kMenuIconLabel,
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
                      selectedAddress(index, context);
                    },
                    child: AddressDetailsWidget(
                      itemIndex: index,
                      recordPtpMomAddressEntity: widget.listAdressEntity[index],
                      onClickIcon: (index) {
                        selectedAddress(index, context);
                      },
                    ));
              },
              shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
              itemCount: widget.listAdressEntity.length,
            )
          ],
        ),
      ),
    );
  }

  void selectedAddress(int index, BuildContext buildContext) {
    if (widget.listAdressEntity[index].isAddressValid) {
      for (var item in widget.listAdressEntity) {
        item.isSelected = false;
      }
      setState(() {
        widget.listAdressEntity[index].isSelected =
            !widget.listAdressEntity[index].isSelected;
      });
      widget.onAddressSelection?.call(widget.listAdressEntity[index], index);
      Navigator.of(buildContext).pop();
    }
  }
}
