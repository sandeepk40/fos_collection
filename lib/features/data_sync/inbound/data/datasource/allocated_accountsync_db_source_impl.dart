import "package:realm/realm.dart";

import "../models/allocated_account_db.dart";

import "../../../../../core/constants/app_constants.dart";

abstract class AllocatedAccountSyncDBSource {
  bool storeAllocatedAccounts(List<AllocatedAccountDB> accounts);
  bool clearAllocatedAccountsOldThan(DateTime date);
}

class AllocatedAccountSyncDBSourceImpl implements AllocatedAccountSyncDBSource {
  late Realm realm;

  AllocatedAccountSyncDBSourceImpl([Realm? realmObject]) {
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
  bool storeAllocatedAccounts(List<AllocatedAccountDB> accounts) {
    if (accounts.isEmpty) {
      return false;
    }

    try {
      realm.write(() {
        realm.addAll(accounts, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  bool clearAllocatedAccountsOldThan(DateTime date) {
    try {
      List<AllocatedAccountDB> oldAccounts = realm.query<AllocatedAccountDB>(r"syncDate < $0", [date]).toList();
      // print("Deleted: ${oldAccounts.map((e) => "${e.hpaNumber}=>${e.accountStatus}")}");
      realm.write(() {
        realm.deleteMany(oldAccounts);
      });
      return true;
    } catch (err) {
      return false;
    }
  }
}
