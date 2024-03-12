import "dart:core";

import "package:intl/intl.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../domain/entities/notification_entity.dart";
import "package:database/collection/notifications/tables/collections_notifications_db.dart";

class NotificationEntityMapper {
  static List<NotificationEntity> userNotificationList(
      List<CollectionsNotificationsDB> notificationDbData) {
    return notificationDbData
        .map((dbNotification) => NotificationEntity(
              notificationId: dbNotification.id,
              notificationType: dbNotification.notificationType,
              notificationTime:
                  _getReadableDateTime(dbNotification.notificationTime),
              loanAccounts: dbNotification.loanAccounts
                  .map((accounts) => accounts)
                  .toList(),
              notificationTitle:
                  _getReadableTitle(dbNotification.notificationType),
              isNotificationReadByUser: dbNotification.isNotificationRead,
              notificationContent: _getReadableContent(
                  dbNotification.notificationType,
                  dbNotification.loanAccounts.length,
                  receiptNumber: dbNotification.receiptNumber ?? "",
                  errorReportedDate: dbNotification.errorReportedDate ?? ""),
            ))
        .toList();
  }

  static String? _getReadableDateTime(DateTime? dateTime) {
    bool isItSameDay = DateTimeHelper.isSameDay(
        DateTimeHelper.dayOfToday(), dateTime ?? DateTime.now());

    if (isItSameDay) {
      return DateFormat(kTimeFormat24Hours)
          .format(dateTime?.toLocal() ?? DateTime.now().toLocal());
    }
    return DateFormat(kDateTimeFormat24HourMonthInName)
        .format(dateTime?.toLocal() ?? DateTime.now().toLocal());
  }

  static String? _getReadableTitle(String? category) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return kNewAllocatedAccountCaseNotificationHeader;

      case kCCReferredNotificationType:
        return kNewCCCaseNotificationHeader;

      case kReceiptWithErrorType:
        return kReceiptWithErrorNotificationHeader;
    }
    return null;
  }

  static String? _getReadableContent(String? category, int count,
      {String? receiptNumber, String? errorReportedDate}) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return count.toString() + kNewAllocatedAccountCaseNotificationBody;

      case kCCReferredNotificationType:
        return kCCNotificationBodyPrefix +
            count.toString() +
            kCCNotificationBodySuffix;

      case kReceiptWithErrorType:
        int noOfDays = (errorReportedDate?.isNotEmpty ?? false)
            ? DateTime.parse(errorReportedDate!)
                .difference(DateTime.now().toLocal())
                .inDays
                .abs()
            : 0;
        return "$kReceiptErrorNotificationBodyPrefix $receiptNumber $kReceiptErrorNotificationBodySuffix $noOfDays $kDays.";
    }
    return null;
  }
}
