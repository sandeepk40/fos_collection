import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:realm/realm.dart';

import '../../model/master_allocated_accounts_filter_db.dart';
import '../../model/master_filter_response_model.dart';

abstract class FiltersDbDataSource {
  void saveFilters(List<MasterAllocatedAccountsFilterDB> filterData);

  List<MasterAllocatedAccountsFilterDB> fetchFilters();
}

class FiltersDbDataSourceImpl extends FiltersDbDataSource {
  late Realm realm;

  FiltersDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            MasterAllocatedAccountsFilterDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  void saveFilters(List<MasterAllocatedAccountsFilterDB> filterData) {
    if (filterData.isEmpty) {
      return;
    }
    realm.write(() {
      realm.deleteAll<MasterAllocatedAccountsFilterDB>();
      realm.addAll(filterData, update: true);
    });
  }

  @override
  List<MasterAllocatedAccountsFilterDB> fetchFilters() {
    return realm.all<MasterAllocatedAccountsFilterDB>().toList();
  }
}
