// import 'package:fos_collection/core/utils/realm_helper.dart';
// import 'package:fos_collection/features/accounts/data/model/account_listing_response_model.dart';
// import 'package:realm/realm.dart';

import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:realm/realm.dart';

abstract class AllocatedAccountsDbDataSource {
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch);
}

class AllocatedAccountsDbDataSourceImpl extends AllocatedAccountsDbDataSource {
  late Realm realm;

  AllocatedAccountsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            AllocatedAccountDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? query) {
    if (query?.isNotEmpty ?? true) {
      String formedQuery = "(";
      query?.forEach((index, selectedOptions) {
        formedQuery += "${selectedOptions.value} = true ";
        if(index != query.length) formedQuery += "OR ";
      });
      formedQuery += ")";
      var accountList = realm
          .all<AllocatedAccountDB>()
          .query(formedQuery)
          .toList();
      return accountList;
    } else {
      var accountList = realm
          .all<AllocatedAccountDB>()
      //TODO: Skip and take is not supported in the Realm 1.2.0 version for pagination
      // .skip(currentPage * itemsPerPage)
      // .take(itemsPerPage)
          .toList();
      return accountList;
    }
  }
}
