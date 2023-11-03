import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:realm/realm.dart';
import '../../model/allocated_accounts_filters_db.dart';


abstract class AllocatedAccountsFiltersDbDataSource {
  bool saveFilters(List<AllocatedAccountsFilterDB> filterData);
  List<AllocatedAccountsFilterDB> fetchFilters();
}

class AllocatedAccountsFiltersDbDataSourceImpl extends AllocatedAccountsFiltersDbDataSource {
  late Realm realm;

  AllocatedAccountsFiltersDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            AllocatedAccountsFilterDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  bool saveFilters(List<AllocatedAccountsFilterDB> filterData) {
    if (filterData.isNotEmpty) {
      try {
        realm.write(() {
          realm.deleteAll<AllocatedAccountsFilterDB>();
          realm.addAll(filterData, update: true);
        });
        return true;
      } catch (e) {
        return false;
      }
    }
    return false;
  }

  @override
  List<AllocatedAccountsFilterDB> fetchFilters() {
    return realm.all<AllocatedAccountsFilterDB>().toList();
  }
}
