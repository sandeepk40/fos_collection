import 'package:realm/realm.dart';

import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';

import 'package:fos_collection/core/constants/app_constants.dart';

abstract class AllocatedAccountSyncDBSource {
  bool storeAllocatedAccounts(List<AllocatedAccountDB> accounts);
}

class AllocatedAccountSyncDBSourceImpl implements AllocatedAccountSyncDBSource {
  late Realm realm;

  AllocatedAccountSyncDBSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            AllocatedAccountDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  bool storeAllocatedAccounts(List<AllocatedAccountDB> accounts) {
    try {
      realm.write(() {
        realm.addAll(accounts, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }
}
