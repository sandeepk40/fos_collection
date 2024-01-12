import "dart:collection";
import "dart:core";
import "package:intl/intl.dart";
import "package:realm/realm.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/notification_entity.dart";
import "../../model/collections_notifications_db.dart";
import "../../model/notification_entity_mapper.dart";

abstract class NotificationsDbDataSource {
  List<NotificationEntity> fetchReceivedNotifications(int? requiredDays);
  bool saveGroupNotifications(List<CollectionsNotificationsDB> notifications);
  Future<bool> markNotificationsAsRead(String notificationId);
  bool deleteOldNotifications();
  int? getUnReadNotificationCount();
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [CollectionsNotificationsDB.schema],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<NotificationEntity> fetchReceivedNotifications(int? requiredDays) {
    int requiredDaysOfNotification = requiredDays ?? kNotificationThresholdPeriod;
    final notificationData = realm.query<CollectionsNotificationsDB>(r'notificationTime >= $0', [_getNDaysBefore(requiredDaysOfNotification)]).toList();
    return _userNotificationList(notificationData).toList();
  }

  @override
  bool saveGroupNotifications(List<CollectionsNotificationsDB> notifications) {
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
    CollectionsNotificationsDB? event = realm.find<CollectionsNotificationsDB>(notificationId);
    try {
      if(event != null){
        await realm.writeAsync(() {
          event.isNotificationRead = true;
        });
      }
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  bool deleteOldNotifications() {
    try {
      DateTime lastNDays = _getNDaysBefore(kNotificationThresholdPeriod);
      List<CollectionsNotificationsDB> oldNotifications = realm.query<CollectionsNotificationsDB>(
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
          realm.query<CollectionsNotificationsDB>(formedQuery).toList().length;
      return notificationCount;
    }
    return null;
  }

  Iterable<NotificationEntity> _userNotificationList(List<CollectionsNotificationsDB> notificationDbData) {
    return NotificationEntityMapper().userNotificationList(notificationDbData);
  }

  DateTime _getNDaysBefore(int daysBackwardCount) {
    DateTime now = DateTime.now().toLocal();
    DateTime nDaysFromNow = now.subtract(Duration(days: daysBackwardCount));
    return DateTime(nDaysFromNow.year, nDaysFromNow.month, nDaysFromNow.day, nDaysFromNow.hour, nDaysFromNow.minute);
  }
}
