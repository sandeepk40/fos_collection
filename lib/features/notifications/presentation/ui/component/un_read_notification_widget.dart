import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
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
          left: Constants.kSize15,
          right: Constants.kSize15,
          top: Constants.kSize5),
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
            decoration: BoxDecoration(
                color: context.getColor(item.isNotificationReadByUser ?? false
                    ? AppColor.primary_white
                    : AppColor.secondary_light_blue2),
                border: Border(
                  left: BorderSide(
                    color: context.getColor(
                        item.isNotificationReadByUser ?? false
                            ? AppColor.primary_white
                            : AppColor.secondary_blue),
                    width: Constants.kSize5,
                  ),
                )),
            child: Padding(
              padding: const EdgeInsets.all(Constants.kSize10),
              child: Wrap(
                runSpacing: Constants.kSize8,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${_getReadableTitle(item.notificationType, context)}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: context.getColor(AppColor.primary_black)),
                      ),
                      Text(
                        item.notificationTime ?? "",
                        style: TextStyle(
                            fontSize: Constants.kSize10,
                            color: context
                                .getColor(AppColor.primary_disabled_grey)),
                      ),
                    ],
                  ),
                  Text(
                    "${_getReadableContent(item.notificationType, item.loanAccounts?.length ?? 0, receiptNumber: item.receiptNo, errorReportedDate: item.errorReportedDate, ticketId: item.ticketid, context: context)}",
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

  String? _getReadableTitle(String? category, BuildContext context) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return context.collectionCommonLocalization
            .newAllocatedAccountCaseNotificationHeader;

      case kCCReferredNotificationType:
        return context.collectionCommonLocalization.newCCCaseNotificationHeader;

      case kHelpdeskNotificationType:
        return context.collectionCommonLocalization.ticketHasBeenResolved;

      case kReceiptWithErrorNotificationType:
        return context
            .collectionCommonLocalization.receiptWithErrorNotificationHeader;
      default:
        return null;
    }
  }

  String? _getReadableContent(String? category, int count,
      {String? receiptNumber,
      String? errorReportedDate,
      String? ticketId,
      required BuildContext context}) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return "$count ${context.collectionCommonLocalization.newAllocatedAccountCaseNotificationBody}";

      case kCCReferredNotificationType:
        return "${context.collectionCommonLocalization.ccNotificationBodyPrefix} $count ${context.collectionCommonLocalization.ccNotificationBodySuffix}";

      case kCCReferredNotificationType:
        return "${context.collectionCommonLocalization.ccNotificationBodyPrefix} $count ${context.collectionCommonLocalization.ccNotificationBodySuffix}";

      case kHelpdeskNotificationType:
        return "${context.collectionCommonLocalization.helpdeskNotificationSubtitlePrefix} $ticketId ${context.collectionCommonLocalization.helpdeskNotificationSubtitleSuffix}";

      case kReceiptWithErrorNotificationType:
        int noOfDays = (errorReportedDate?.isNotEmpty ?? false)
            ? DateTime.parse(errorReportedDate!)
                .difference(DateTime.now().toLocal())
                .inDays
                .abs()
            : 0;
        return "${context.collectionCommonLocalization.receiptErrorNotificationBodyPrefix} $receiptNumber ${context.collectionCommonLocalization.receiptErrorNotificationBodySuffix} $noOfDays ${context.collectionCommonLocalization.days}.";
      default:
        return null;
    }
  }
}
