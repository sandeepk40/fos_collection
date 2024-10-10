import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../../../common/cloud_telephony/widget/call_widget.dart";

class ContactActionItemWidget extends StatelessWidget {
  final IconData iconData;
  final Function(ContactActionItemType?) onTap;
  final String label;
  final bool isEnable;
  final ContactActionItemType? contactActionItemType;
  final List<ContactNumberEntity> listContactNumber;
  final String hpaNumber;

  const ContactActionItemWidget(
      {Key? key,
      required this.iconData,
      required this.onTap,
      required this.label,
      this.isEnable = true,
      required this.listContactNumber,
      required this.hpaNumber,
      required this.contactActionItemType})
      : super(key: key);

  bool isContactNumberAvailable() {
    if (listContactNumber.isEmpty) {
      return false;
    }
    return listContactNumber.first.phoneNumber?.isNotEmpty ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return (contactActionItemType == ContactActionItemType.call) &&
            (isContactNumberAvailable())
        ? CallWidget(
            contactNumberEntity: listContactNumber,
            hpaNumber: hpaNumber,
            isCircleCallButton: false,
            onTap: () => onTap(contactActionItemType),
          )
        : InkWell(
            onTap: () => isEnable ? onTap(contactActionItemType) : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const SizedBox(
                  height: Constants.kSize8,
                ),
                Icon(
                  iconData,
                  color: isEnable
                      ? context.getColor(AppColor.primary_shadow_black)
                      : context.getColor(AppColor.primary_disabled_grey),
                  size: Constants.kSize16,
                  //semanticLabel: "phoneIcon",
                ),
                const SizedBox(
                  height: Constants.kSize8,
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    label,
                    style: isEnable
                        ? Theme.of(context).textTheme.bodySmall
                        : Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: context
                                .getColor(AppColor.primary_disabled_grey)),
                    textAlign: TextAlign.center,
                  ),
                ), // <-- Text
              ],
            ),
          );
  }
}
