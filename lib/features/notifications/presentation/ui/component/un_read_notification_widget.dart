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
                      Expanded(
                        child: Text(
                          "${_getReadableTitle(notificationEntity: item, context: context)}",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: context.getColor(AppColor.primary_black)),
                        ),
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
                    "${_getReadableContent(item.loanAccounts?.length ?? 0, context: context, notificationEntity: item)}",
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

  String? _getReadableTitle(
      {required NotificationEntity notificationEntity,
      required BuildContext context}) {
    switch (notificationEntity.notificationType) {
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

      case kReceiptWithErrorAbmAcmNotificationType:
        return "${notificationEntity.userName} has not resolved error reported on ${notificationEntity.noOfReceipts} receipts"; //TODO: add in localizations

      case kRejectedPisForAbmAcmNotificationType:
        return "PIS no. ${notificationEntity.pisNumber} has not been actioned.";
      default:
        return null;
    }
  }

  String? _getReadableContent(int count,
      {required BuildContext context,
      required NotificationEntity notificationEntity}) {
    switch (notificationEntity.notificationType) {
      case kAllocatedAccountsNotificationType:
        return "$count ${context.collectionCommonLocalization.newAllocatedAccountCaseNotificationBody}";

      case kCCReferredNotificationType:
        return "${context.collectionCommonLocalization.ccNotificationBodyPrefix} $count ${context.collectionCommonLocalization.ccNotificationBodySuffix}";

      case kCCReferredNotificationType:
        return "${context.collectionCommonLocalization.ccNotificationBodyPrefix} $count ${context.collectionCommonLocalization.ccNotificationBodySuffix}";

      case kHelpdeskNotificationType:
        return "${context.collectionCommonLocalization.helpdeskNotificationSubtitlePrefix} ${notificationEntity.ticketid} ${context.collectionCommonLocalization.helpdeskNotificationSubtitleSuffix}";

      case kReceiptWithErrorNotificationType:
        int noOfDays =
            (notificationEntity.errorReportedDate?.isNotEmpty ?? false)
                ? DateTime.parse(notificationEntity.errorReportedDate!)
                    .difference(DateTime.now().toLocal())
                    .inDays
                    .abs()
                : 0;
        return "${context.collectionCommonLocalization.receiptErrorNotificationBodyPrefix} ${notificationEntity.receiptNo} ${context.collectionCommonLocalization.receiptErrorNotificationBodySuffix} $noOfDays ${context.collectionCommonLocalization.days}.";

      case kReceiptWithErrorAbmAcmNotificationType:
        return "${notificationEntity.userName} has not resolved ${notificationEntity.noOfReceipts} receipts post error being reported. Click this notification to call and notify the executive to resolve this issue."; //TODO: add text in localization

      case kRejectedPisForAbmAcmNotificationType:
        return "PIS no. ${notificationEntity.pisNumber} has not been actioned by FE ${notificationEntity.userName} since last ${DateTime.now().difference(DateTime.parse(notificationEntity.rejectedDate ?? "")).abs().inDays} days. Click this notification to call the FE and notify the executive to rectify this PIS.";
      default:
        return null;
    }
  }
}
