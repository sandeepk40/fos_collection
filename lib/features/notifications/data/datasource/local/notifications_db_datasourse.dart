import "dart:collection";
import "dart:core";
import "package:intl/intl.dart";
import "package:realm/realm.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/notification_entity.dart";
import "../../model/notification_entity_mapper.dart";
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
    var formedQuery = "notificationTime > ${_getNDaysBefore(kNotificationThresholdPeriod)}  SORT (notificationTime DESC)";
    if (formedQuery?.isNotEmpty ?? false) {
      final notificationData = realm.query<NotificationsDB>(formedQuery!).toList();
      return _userNotificationList(notificationData).toList();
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

  @override
  bool deleteOldNotifications() {
    try {
      int lastNDays = _getNDaysBefore(kNotificationThresholdPeriod);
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

  Iterable<NotificationEntity> _userNotificationList(List<NotificationsDB> notificationDbData) {
    return NotificationEntityMapper().userNotificationList(notificationDbData);
  }

  int _getNDaysBefore(int daysBackwardCount) {
    DateTime now = DateTime.now();
    DateTime lastSevenDays = now.subtract(Duration(days: daysBackwardCount));
    return DateTime.parse(lastSevenDays.toString()).millisecondsSinceEpoch;
  }


}
