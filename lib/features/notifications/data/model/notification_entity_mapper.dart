import "dart:collection";
import "dart:core";

import "package:intl/intl.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../domain/entities/notification_entity.dart";
import "package:database/collection/notifications/tables/collections_notifications_db.dart";

class NotificationEntityMapper {
  static List<NotificationEntity> userNotificationList(
      List<CollectionsNotificationsDB> notificationDbData) {
    return notificationDbData.map((dbNotification) => NotificationEntity(
        notificationId: dbNotification.id,
        notificationType: dbNotification.notificationType,
        notificationTime: _getReadableDateTime(dbNotification.notificationTime),
        loanAccounts: dbNotification.loanAccounts.map((accounts) => accounts).toList(),
        notificationTitle: _getReadableTitle(dbNotification.notificationType),
        isNotificationReadByUser: dbNotification.isNotificationRead,
        notificationContent: _getReadableContent(
            dbNotification.notificationType,
            dbNotification.loanAccounts.length))).toList();
  }

  static String? _getReadableDateTime(DateTime? dateTime) {
    bool isItSameDay = DateTimeHelper.isSameDay(DateTimeHelper.dayOfToday(), dateTime ?? DateTime.now().toLocal());

    if (isItSameDay) {
      return DateFormat(kTimeFormat24Hours).format(dateTime?.toLocal() ?? DateTime.now().toLocal());
    }
    return DateFormat(kDateTimeFormat24HourMonthInName).format(dateTime?.toLocal() ?? DateTime.now().toLocal());
  }

  static String? _getReadableTitle(String? category) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return kNewAllocatedAccountCaseNotificationHeader;

      case kCCReferredNotificationType:
        return kNewCCCaseNotificationHeader;
    }
    return null;
  }

  static String? _getReadableContent(String? category, int count) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return count.toString() + kNewAllocatedAccountCaseNotificationBody;

      case kCCReferredNotificationType:
        return kCCNotificationBodyPrefix +
            count.toString() +
            kCCNotificationBodySuffix;
    }
    return null;
  }
}
