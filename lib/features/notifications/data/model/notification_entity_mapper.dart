import "dart:collection";
import "dart:core";

import "package:intl/intl.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../domain/entities/notification_entity.dart";
import "notifications_db.dart";

class NotificationEntityMapper {
  Iterable<NotificationEntity> userNotificationList(
      List<NotificationsDB> notificationDbData) {
    return notificationDbData.map((dbNotification) => NotificationEntity(
        notificationId: dbNotification.id,
        notificationType: dbNotification.notificationType,
        notificationTime: _getReadableDateTime(dbNotification.notificationTime),
        notificationTimeStamp: dbNotification.notificationTime,
        loanAccounts: dbNotification.notifications
            .map((e) => e.loanAccountNumber)
            .toList(),
        notificationTitle: _getReadableTitle(dbNotification.notificationType),
        isNotificationReadByUser: dbNotification.isNotificationRead,
        notificationContent: _getReadableContent(
            dbNotification.notificationType,
            dbNotification.notifications.length)));
  }

  String? _getReadableDateTime(int? dateTimeInMilliSeconds) {
    DateTime dateTime =
        DateTime.fromMillisecondsSinceEpoch(dateTimeInMilliSeconds ?? 0);
    bool isItSameDay = DateTimeHelper.isSameDay(
        DateTimeHelper.dayOfToday(), dateTime ?? DateTime.now());

    if (isItSameDay) {
      return DateFormat(kTimeFormat24Hours).format(dateTime ?? DateTime.now());
    }
    return DateFormat(kDateTimeFormat24HourMonthInName)
        .format(dateTime ?? DateTime.now());
  }

  String? _getReadableTitle(String? category) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return kNewAllocatedAccountCaseNotificationHeader;

      case kCCReferredNotificationType:
        return kNewCCCaseNotificationHeader;
    }
    return null;
  }

  String? _getReadableContent(String? category, int count) {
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
