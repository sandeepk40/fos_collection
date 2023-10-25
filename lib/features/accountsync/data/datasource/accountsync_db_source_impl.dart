import 'package:realm/realm.dart';

import 'package:fos_collection/features/accountsync/data/models/allocated_account_db.dart';

import '../../../../core/constants/app_constants.dart';

abstract class AccountSyncDBSource {
  bool storeAllocatedAccounts(List<AllocatedAccountDB> accounts);
}

class AccountSyncDBSourceImpl implements AccountSyncDBSource {
  late Realm realm;

  AccountSyncDBSourceImpl([Realm? realmObject]) {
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
