import "dart:core";
import "package:realm/realm.dart";
import "../../model/collections_notifications_db.dart";

abstract class NotificationsDbDataSource {
  List<CollectionsNotificationsDB> fetchReceivedNotifications(
      DateTime nDaysBeforeDate);

  bool saveGroupNotifications(List<CollectionsNotificationsDB> notifications);

  Future<bool> markNotificationsAsRead(String notificationId);

  bool deleteOldNotifications(DateTime lastNDays);

  int? getUnReadNotificationCount();
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl({Realm? realm, required int buildNumber}) {
    this.realm = realm ??
        Realm(Configuration.local(
          [CollectionsNotificationsDB.schema],
          schemaVersion: buildNumber,
        ));
  }

  @override
  List<CollectionsNotificationsDB> fetchReceivedNotifications(
      DateTime nDaysBeforeDate) {
    final notificationData = realm.query<CollectionsNotificationsDB>(
        r'notificationTime >= $0 SORT (notificationTime DESC)', [nDaysBeforeDate]).toList();
    return notificationData;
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
    CollectionsNotificationsDB? event =
        realm.find<CollectionsNotificationsDB>(notificationId);
    try {
      if (event != null) {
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
  bool deleteOldNotifications(DateTime lastNDays) {
    try {
      List<CollectionsNotificationsDB> oldNotifications = realm
          .query<CollectionsNotificationsDB>(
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
}
