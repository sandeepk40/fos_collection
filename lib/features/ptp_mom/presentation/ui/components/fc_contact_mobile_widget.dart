import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_details_widget.dart";

class FcContactMobileWidget extends StatefulWidget {
  final List<ContactNumberEntity> listContactEntity;
  final Function? onContactSelection;

  const FcContactMobileWidget(
      {super.key, required this.listContactEntity, this.onContactSelection});

  @override
  State<FcContactMobileWidget> createState() =>
      _RecordPtpMomAddressWidgetState();
}

class _RecordPtpMomAddressWidgetState extends State<FcContactMobileWidget> {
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
                        kChooseContactNumber,
                        style: AppFonts.georamaSemiBold16,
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
              padding: const EdgeInsets.only(top: Constants.kSize10,bottom: Constants.kSize20),
              child: Divider(
                thickness: 1,
                color: kLightGreyColor,
              ),
            ),
            ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox();
              },
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                    onTap: () {
                      selectedAddress(index, context);
                    },
                    child: FcContactDetailsWidget(
                      itemIndex: index,
                      contactEntity: widget.listContactEntity[index],
                      onClickIcon: (index) {
                        selectedAddress(index, context);
                      },
                    ));
              },
              shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
              itemCount: widget.listContactEntity.length,
            )
          ],
        ),
      ),
    );
  }

  void selectedAddress(int index, BuildContext buildContext) {
    if (widget.listContactEntity[index].isNumberValid) {
      for (var item in widget.listContactEntity) {
        item.isSelected = false;
      }
      setState(() {
        widget.listContactEntity[index].isSelected =
        !widget.listContactEntity[index].isSelected;
      });
      widget.onContactSelection?.call(widget.listContactEntity[index], index);
      Navigator.of(buildContext).pop();
    }
  }
}
