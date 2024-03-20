import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";
import "../../../core/collection_enums.dart";
import "../../../core/constants/app_colors.dart";
import "../../../core/entity/contact_number_entity.dart";
import "../../../core/extensions/collection_localization_extension.dart";
import "../../disposition/record_ptp/presentation/ui/components/fc_contact_details_widget.dart";

class ContactNumberListWidget extends StatelessWidget {
  final List<ContactNumberEntity>? listContactEntity;
  final ContactActionItemType? contactActionItemType;
  final Function(ContactNumberEntity contactNumberEntity, int selectedIndex)?
      onTapContactItem;

  const ContactNumberListWidget(
      {super.key,
      this.contactActionItemType,
      required this.listContactEntity,
      required this.onTapContactItem});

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
                              .collectionCommonLocalization.selectAContactText,
                          style: AppFonts.georamaSemiBold16,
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
                    top: Constants.kSize10, bottom: Constants.kSize20),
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
                      ));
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

  void _onContactNumberTap(int index, BuildContext buildContext) {
    onTapContactItem?.call(listContactEntity![index], index);
    Navigator.of(buildContext).pop();
  }
}
