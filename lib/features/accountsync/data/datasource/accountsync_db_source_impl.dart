import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';
import 'package:realm/realm.dart';

import 'package:fos_collection/features/accountsync/data/models/allocated_account_db_model.dart';
import 'package:fos_collection/features/accountsync/domain/entities/account_offline_entity.dart';

import '../../../../core/constants/app_constants.dart';

abstract class AccountSyncDBSource {
  bool storeAllocatedAccounts(List<AllocatedAccountDBModel> accounts);
}

class AccountSyncDBSourceImpl implements AccountSyncDBSource {
  late Realm realm;

  AccountSyncDBSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local([
          AllocatedAccountDBModel.schema,
        ], schemaVersion: databaseSchemaVersion));
  }

  @override
  bool storeAllocatedAccounts(List<AllocatedAccountDBModel> accounts) {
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
