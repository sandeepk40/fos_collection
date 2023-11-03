import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:realm/realm.dart';

abstract class AllocatedAccountsDbDataSource {
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage);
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
      int currentPage, int itemsPerPage) {
    return buildSortDefaultQuery();
  }

  List<AllocatedAccountDB> sortByDateAmount(List<AllocatedAccountDB>? list) {
    if (list != null && list.isNotEmpty) {
      list.sort((a, b) {
        DateTime aDate = a.dDate ??
            DateTime(2000, 1, 1); // Provide a default date if a.dDate is null
        DateTime bDate = b.dDate ??
            DateTime(2000, 1, 1); // Provide a default date if b.dDate is null
        return bDate.compareTo(aDate);
      });
      list.sort((a, b) => b.amount.compareTo(a.amount));
      list.reversed.toList();
      return list;
    } else {
      return [];
    }
  }

  List<AllocatedAccountDB> buildSortDefaultQuery() {
    List<AllocatedAccountDB> listAllocatedAccounts = [];
    String buildQuery = '';
    buildQuery = 'unpaidThisMonth = true';
    var accountListUnpaid =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts.addAll(sortByDateAmount(accountListUnpaid));

    buildQuery = 'partiallyPaid = true AND frequency = "Monthly"';
    var accountListPartially =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts.addAll(sortByDateAmount(accountListPartially));

    buildQuery = 'partiallyPaid = true AND frequency = "Quartely"';
    var accountListPartiallyQuartely =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListPartiallyQuartely));

    buildQuery = 'partiallyPaid = true AND frequency = "Half-yearly"';
    var accountListPartiallyHalfYearly =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListPartiallyHalfYearly));

    buildQuery = 'fullyPaid = true AND frequency = "Monthly"';
    var accountListFullyPaid =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts.addAll(sortByDateAmount(accountListFullyPaid));

    buildQuery = 'fullyPaid = true AND frequency = "Quartely"';
    var accountListFullyPaidQuartely =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListFullyPaidQuartely));

    buildQuery = 'fullyPaid = true AND frequency = "Half-yearly"';
    var accountListFullyPaidHalfYearly =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListFullyPaidHalfYearly));
    return listAllocatedAccounts;
  }
}
