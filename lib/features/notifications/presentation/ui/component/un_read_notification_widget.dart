import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:realm/realm.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/notification_entity.dart";

class UnReadNotificationCardWidget extends StatelessWidget {
  final Function(NotificationEntity) onTap;
  final NotificationEntity item;
  const UnReadNotificationCardWidget(this.item, {Key? key, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          left: Constants.kSize20, right: Constants.kSize20,top: Constants.kSize5),
      child: GestureDetector(
        onTap: () => onTap(item),
        child: Card(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Constants.kSize10),
          ),
          color: context
              .getColor(AppColor.primary_white), // Set the card to transparent
          child: Container(
            height: Constants.kSize100,
            decoration: BoxDecoration(
                color: context.getColor(item.isNotificationReadByUser??false ?AppColor.primary_white:AppColor.secondary_light_blue2),
                border: Border(
                  left: BorderSide(
                    color: context.getColor(item.isNotificationReadByUser??false ?AppColor.primary_white:AppColor.secondary_blue),
                    width: Constants.kSize5,
                  ),
                )),
            child: Padding(
              padding: const EdgeInsets.all(Constants.kSize15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        kNewAllocatedAccountCaseNotificationHeader,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: context.getColor(AppColor.primary_black)),
                      ),
                      Text(
                        "18:06",
                        style: TextStyle(
                            color:
                                context.getColor(AppColor.primary_disabled_grey)),
                      ),
                    ],
                  ),
                  Text(
                    kNewAllocatedAccountCaseNotificationBody,
                    style: TextStyle(
                        fontWeight: FontWeight.normal,
                        color: context.getColor(AppColor.primary_black)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
