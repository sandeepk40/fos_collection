import "dart:collection";
import "dart:core";
import "package:intl/intl.dart";
import "package:realm/realm.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/notification_entity.dart";
import "../../model/notifications_db.dart";

abstract class NotificationsDbDataSource {
  List<NotificationEntity> fetchReceivedNotifications();
  bool saveGroupNotifications(List<NotificationsDB> notifications);
  Future<bool> markNotificationsAsRead(String notificationId);
  bool deleteOldNotifications();
  int? getUnReadNotificationCount();
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [NotificationsDB.schema, NotificationDetailDB.schema],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<NotificationEntity> fetchReceivedNotifications() {
    var formedQuery = "notificationTime > ${getNDaysBefore(7)}";
    if (formedQuery?.isNotEmpty ?? false) {
      final notificationData =
          realm.query<NotificationsDB>(formedQuery!).toList();
      return userNotificationList(notificationData).toList();
    }
    return [];
  }

  @override
  bool saveNotifications(List<NotificationsDB> notifications) {
    if (notifications.isEmpty) {
      return false;
    }

    try {
      realm.write(() {
        realm.addAll(notifications, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  String? getReadableDateTime(int? dateTimeInMilliSeconds) {
    DateTime dateTime =
        DateTime.fromMillisecondsSinceEpoch(dateTimeInMilliSeconds ?? 0);
    bool isItSameDay = DateTimeHelper.isSameDay(
        DateTimeHelper.dayOfToday(), dateTime ?? DateTime.now());

    if (isItSameDay) {
      return DateFormat('HH:mm').format(dateTime ?? DateTime.now());
    }
    return DateFormat('dd MMM, HH:mm').format(dateTime ?? DateTime.now());
  }

  String? getReadableTitle(String? category) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return kNewAllocatedAccountCaseNotificationHeader;

      case kCCReferedNotificationType:
        return kNewCCCaseNotificationHeader;
    }
    return null;
  }

  String? getReadbleContent(String? category, int count) {
    switch (category) {
      case kAllocatedAccountsNotificationType:
        return count.toString()+kNewAllocatedAccountCaseNotificationBody;

      case kCCReferedNotificationType:
        return kCCNotificationBodyPrefix+count.toString()+kCCNotificationBodySuffix;
    }
    return null;
  }

  @override
  bool saveGroupNotifications(List<NotificationsDB> notifications) {
    if (notifications.isEmpty) {
      return false;
    }

    try {
      realm.write(() {
        realm.addAll(notifications, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  Future<bool> markNotificationsAsRead(String notificationId) async {
    NotificationsDB? event = realm.find<NotificationsDB>(notificationId);
    try {
      await realm.writeAsync(() {
        event?.isNotificationRead = true;
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  Iterable<NotificationEntity> userNotificationList(
      List<NotificationsDB> notificationDbData) {
    return notificationDbData.map((dbNotification) => NotificationEntity(
        notificationId: dbNotification.id,
        notificationType: dbNotification.notificationType,
        notificationTime: getReadableDateTime(dbNotification.notificationTime),
        notificationTimeStamp: dbNotification.notificationTime,
        loanAccounts: dbNotification.notifications
            .map((e) => e.loanAccountNumber)
            .toList(),
        notificationTitle: getReadableTitle(dbNotification.notificationType),
        isNotificationReadByUser: dbNotification.isNotificationRead,
        notificationContent: getReadbleContent(dbNotification.notificationType,
            dbNotification.notifications.length)));
  }

  @override
  bool deleteOldNotifications() {
    try {
      int lastNDays = getNDaysBefore(7);
      List<NotificationsDB> oldNotifications = realm.query<NotificationsDB>(
          r"notificationTime < $0", [lastNDays]).toList();
      realm.write(() {
        realm.deleteMany(oldNotifications);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  int getNDaysBefore(int daysBackwardCount) {
    DateTime now = DateTime.now();
    DateTime lastSevenDays = now.subtract(Duration(days: daysBackwardCount));
    return DateTime.parse(lastSevenDays.toString()).millisecondsSinceEpoch;
  }

  @override
  int? getUnReadNotificationCount() {
    var formedQuery = "isNotificationRead == false";
    if (formedQuery.isNotEmpty) {
      final notificationCount =
          realm.query<NotificationsDB>(formedQuery).toList().length;
      return notificationCount;
    }
    return null;
  }
}
