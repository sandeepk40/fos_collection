import "package:realm/realm.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../model/notifications_db.dart";

abstract class NotificationsDbDataSource {
  List<NotificationsDB> fetchNotifications();
  bool saveNotifications(List<NotificationsDB> filterData);
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            NotificationsDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<NotificationsDB> fetchNotifications() {
      var formedQuery = buildQuery();
      if (formedQuery?.isNotEmpty ?? false) {
        final notificationGroup = realm.query<NotificationsDB>(formedQuery!).toList();
        return notificationGroup;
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

 String? buildQuery() {
   DateTime now = DateTime.now();
   DateTime lastSevenDays = now.subtract(Duration(days: 7));

   return "(notificationTime = $lastSevenDays  GROUP BY notificationType) GROUP BY notificationGroup ";
 }

}

