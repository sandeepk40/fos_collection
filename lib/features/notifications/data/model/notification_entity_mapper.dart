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
            errorReportedDate: dbNotification.errorReportedDate ?? "",
            receiptNo: dbNotification.receiptNumber ?? "",
            isNotificationReadByUser: dbNotification.isNotificationRead,
            notificationTitle: dbNotification.notificationTitle,
            ticketid: dbNotification.ticketid,
            allocateduser: dbNotification.allocateduser,
            ticketstatus: dbNotification.ticketstatus,
            contactNo: dbNotification.contactNo,
            noOfReceipts: dbNotification.noOfReceipts,
            userName: dbNotification.userName,
            pisNumber: dbNotification.pisNumber,
            rejectedDate: dbNotification.rejectedDate,
            loanAccountNumber: dbNotification.loanAccountNumber,
            subDisposition: dbNotification.subDisposition,
            notificationSubtype: dbNotification.notificationSubtype,
            nachStatus: dbNotification.nachStatus,
            nachMode: dbNotification.nachMode,
            srVisitStatus: dbNotification.srVisitStatus,
            srVisitActDate: dbNotification.srVisitActDate))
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
}
