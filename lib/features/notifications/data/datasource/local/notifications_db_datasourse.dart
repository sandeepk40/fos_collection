import "package:realm/realm.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../data_sync/inbound/data/models/allocated_account_db.dart";

abstract class NotificationsDbDataSource {
  List<NotificationListDB> fetchNotifications();
}

class NotificationsDbDataSourceImpl extends NotificationsDbDataSource {
  late Realm realm;

  NotificationsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            AllocatedAccountDB.schema,
            ContactNumberListDB.schema,
            ContactAddressListDB.schema,
            PaymentHistoryListDB.schema,
            NotificationListDB.schema
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<NotificationListDB> fetchNotifications() {
    final query = "";
    final filteredResult = realm.query<NotificationListDB>(query).toList();
    return filteredResult;
  }
}

