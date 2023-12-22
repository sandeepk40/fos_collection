import "package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../allocated_accountsync/data/models/allocated_account_db.dart";
import "package:realm/realm.dart";

import "../../../../../core/constants/app_strings.dart";

abstract class AllocatedAccountsDbDataSource {
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText});
}

class AllocatedAccountsDbDataSourceImpl extends AllocatedAccountsDbDataSource {
  late Realm realm;
  final Map<String, String> mapFilterFieldAndValues = {
    kColumnAIC: kAIC,
    kColumnRollBack: kRollback,
    kColumnOpenPTP: kOpenPTP,
    kColumnBrokenPTP: kBrokenPTP,
    kColumnNewAllocation: kNewAllocations,
    kColumnFollowUp: kFollowUp,
    kColumnNBD: kNBD,
    kColumnFullyPaid: kFullyPaid,
    kColumnForwardFlow: kForwardFlow,
    kColumnUnpaidMonth: kUnPaidForThisMonth,
    kColumnNormalised: kNormalFlow,
    kColumnSupervisorVisitNeeded: kSuperVisorVisitNeeded,
    kColumnPreApprovedSettlementOffer: kPreApprovedSettlementOffer,
    kColumnApprovedSettlement: kSettlementApproved,
    kColumnLegalInitiated: kLegalInitiated,
    kColumnNACHActive: kNACHActive,
    kColumnNonStarter: kNonStarter,
    kColumnMonthOnBook36: k30PlusMonthOnBook,
    kColumnStabilised: kStabilized,
    kColumnPartiallyPaid: kPartiallyPaid,
    kColumnLastTwoMonthNoMovement: kLast2MonthsNoMovement,
    kColumnFrequency: kFrequencyOfPayments,
    kColumnLastThreeMonthNoMovement: kLast3MonthsNoMovement,
    kColumnCcReferred: kCcReferred
  };

  AllocatedAccountsDbDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            AllocatedAccountDB.schema,
            ContactNumberListDB.schema,
            ContactAddressListDB.schema,
            PaymentHistoryListDB.schema
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? query,
      {String? searchText}) {
    if (query != null && query.isNotEmpty) {
      var formedQuery = buildQuery(query);
      if (formedQuery?.isNotEmpty ?? false) {
        final filteredResult =
            realm.query<AllocatedAccountDB>(formedQuery!).toList();
        return filteredResult;
      }
    }
    if (searchText != null && searchText.isNotEmpty) {
      final filteredResult = realm.query<AllocatedAccountDB>(
        "$kColumnHPANumber == \$0 OR $kColumnVehicleRegNumber == \$0 LIMIT(1)",
        [searchText],
      ).toList();
      return filteredResult;
    }
    return buildSortDefaultQuery();
  }

  //tODO - RAMPAL - REVISIT US
  List<AllocatedAccountDB> buildSortDefaultQuery() {
    List<AllocatedAccountDB> listAllocatedAccounts = [];
    String buildQuery = "";

    buildQuery = "$kColumnUnpaidMonth = true";
    var accountListUnpaid =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts.addAll(sortByDateAmount(accountListUnpaid));

    buildQuery =
        '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kMonthly"';
    var accountListPartially =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts.addAll(sortByDateAmount(accountListPartially));

    buildQuery =
        '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kQuarterly"';
    var accountListPartiallyQuarterly =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListPartiallyQuarterly));

    buildQuery =
        '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kHalfYearly"';
    var accountListPartiallyHalfYearly =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListPartiallyHalfYearly));

    buildQuery = '$kColumnFullyPaid = true AND $kColumnFrequency = "$kMonthly"';
    var accountListFullyPaid =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts.addAll(sortByDateAmount(accountListFullyPaid));

    buildQuery =
        '$kColumnFullyPaid = true AND $kColumnFrequency = "$kQuarterly"';
    var accountListFullyPaidQuarterly =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListFullyPaidQuarterly));

    buildQuery =
        '$kColumnFullyPaid = true AND $kColumnFrequency = "$kHalfYearly"';
    var accountListFullyPaidHalfYearly =
        realm.query<AllocatedAccountDB>(buildQuery).toList();
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListFullyPaidHalfYearly));
    return listAllocatedAccounts;
  }

  List<AllocatedAccountDB> sortByDateAmount(List<AllocatedAccountDB>? list) {
    if (list != null && list.isNotEmpty) {
      list.sort((a, b) {
        DateTime aDate = a.dDate ??
            DateTime(2000); // Provide a default date if a.dDate is null
        DateTime bDate = b.dDate ??
            DateTime(2000); // Provide a default date if b.dDate is null
        return bDate.compareTo(aDate);
      });
      list.sort((a, b) => b.amount.compareTo(a.amount));
      list.reversed.toList();
      return list;
    } else {
      return [];
    }
  }

  String? buildQuery(Map? query) {
    String buildQuery = "";
    var dbEntries = mapFilterFieldAndValues.values;
    query?.forEach((key, value) {
      if (value != null) {
        var valueList = Uri.decodeComponent(value).toString().split(",");
        for (var element in valueList) {
          var elementValue = element.trim();
          if (key.toString().toLowerCase() ==
              "$kColumnRiskRating".toLowerCase()) {
            buildQuery += "$kColumnRiskRating = '$elementValue' OR ";
          } else if (key.toString().toLowerCase() ==
              "$kKeyFrequencyOfPayments".toLowerCase()) {
            buildQuery += "$kColumnFrequency = '$elementValue' OR ";
          } else if (key.toString().toLowerCase() == "$kKeyAgeing") {
            buildQuery += formRange("$kKeyAgeing", elementValue);
          } else if (key.toString().toLowerCase() == "$kSortByKey") {
            // ignore
          } else {
            if (dbEntries.contains(elementValue)) {
              var columName = dbColumnName(elementValue);
              buildQuery += "$columName = true OR ";
            }
          }
        }
      }
    });

    if (buildQuery.trim().endsWith("OR")) {
      buildQuery = buildQuery.substring(0, buildQuery.length - 3);
    }
    var valueOfSortBy = query?["sortBy"] as String?;
    if (valueOfSortBy?.isNotEmpty ?? false) {
      if (buildQuery.isNotEmpty) {
        buildQuery += " AND ${sortBy(valueOfSortBy)}";
      } else {
        buildQuery += sortBy(valueOfSortBy);
      }
    }
    return buildQuery.trim();
  }

  String dbColumnName(value) {
    return mapFilterFieldAndValues.keys
        .firstWhere((key) => mapFilterFieldAndValues[key] == value);
  }

  String formRange(columnName, value) {
    if (value.toString().contains("-")) {
      var range = value.toString().split("-");
      var startRange = int.parse(range[0]);
      var endRange = int.parse(range[1]);
      var list = [for (var i = startRange; i <= endRange; i++) i];
      var queryRange = list.join(",");
      return "$columnName IN {$queryRange} OR ";
    } else if (value.toString().contains("+")) {
      var range = value.toString().replaceAll("+", "");
      var rangeInt = int.parse(range);
      return "$columnName > $rangeInt OR ";
    } else {
      var range = value.toString();
      var rangeInt = int.parse(range);
      return "$columnName == $rangeInt OR ";
    }
  }

  String sortBy(value) {
    if (value.toString().toLowerCase() ==
        "$kDueDateAscendingSort".toLowerCase()) {
      return " TRUEPREDICATE SORT ($kColumnDueDate ASC)";
    } else if (value.toString().toLowerCase() ==
        "$kDueDayAscendingSort".toLowerCase()) {
      return " TRUEPREDICATE SORT ($kColumnDueDay ASC)";
    } else if (value.toString().toLowerCase() ==
        "$kAgeingHighToLowSort".toLowerCase()) {
      return " TRUEPREDICATE SORT ($kKeyAgeing DESC)";
    } else if (value.toString().toLowerCase() ==
        "$kTotalOverdueAmountHighToLowSort".toLowerCase()) {
      return " TRUEPREDICATE SORT ($kColumnAmount DESC)";
    } else {
      return "";
    }
  }
}
