import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";

import "../../../../../../core/utils/date_time_helper.dart";

abstract class AllocatedAccountsDbDataSource {
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP});
}

class AllocatedAccountsDbDataSourceImpl extends AllocatedAccountsDbDataSource {
  late AllocatedAccountSyncDBSource dbSource;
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
    kColumnMonthOnBook36: kNewMonthOnBook36Text,
    kColumnStabilised: kStabilized,
    kColumnPartiallyPaid: kPartiallyPaid,
    kColumnLastTwoMonthNoMovement: kLast2MonthsNoMovement,
    kColumnFrequency: kFrequencyOfPayments,
    kColumnLastThreeMonthNoMovement: kLast3MonthsNoMovement,
    kColumnCcReferred: kCcReferred
  };

  AllocatedAccountsDbDataSourceImpl({AllocatedAccountSyncDBSource? dbSource}) {
    this.dbSource = dbSource ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? query,
      {String? searchText, String? calendarDate, bool? is3BrokenPTP}) {
    if (query != null && query.isNotEmpty) {
      var formedQuery = buildQuery(query);
      if (formedQuery?.isNotEmpty ?? false) {
        final filteredResult =
            dbSource.getAllocatedAccounts(formedQuery!).toList();
        return filteredResult;
      }
    }
    if (searchText != null && searchText.isNotEmpty) {
      final filteredResult = dbSource.getAllocatedAccounts(
        "$kColumnFirstName CONTAINS[c] \$0 OR $kColumnMiddleName CONTAINS[c] \$0 OR $kColumnLastName CONTAINS[c] \$0 OR "
        "$kColumnHPANumber == \$0 OR $kColumnVehicleRegNumber == \$0 ",
        [searchText],
      );
      filteredResult.sort(
          (a, b) => (a.customerName ?? "").compareTo(b.customerName ?? ""));
      return filteredResult;
    }
    if (calendarDate != null && calendarDate.isNotEmpty) {
      final filteredResult = dbSource
          .getAllocatedAccountsForCalenderDate(
              DateTimeHelper.getCalendarDateFromString(calendarDate))
          .toList();
      return filteredResult;
    }

    return buildSortDefaultQuery(is3BrokenPTP: is3BrokenPTP);
  }

  //tODO - RAMPAL - REVISIT US
  List<AllocatedAccountDB> buildSortDefaultQuery({bool? is3BrokenPTP}) {
    List<AllocatedAccountDB> listAllocatedAccounts = [];
    String buildQuery = "";

    buildQuery = "$kColumnUnpaidMonth = true";
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListUnpaid = dbSource.getAllocatedAccounts(buildQuery);
    listAllocatedAccounts.addAll(sortByDateAmount(accountListUnpaid));

    buildQuery =
        '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kMonthly"';
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListPartially = dbSource.getAllocatedAccounts(buildQuery);
    listAllocatedAccounts.addAll(sortByDateAmount(accountListPartially));

    buildQuery =
        '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kQuarterly"';
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListPartiallyQuarterly =
        dbSource.getAllocatedAccounts(buildQuery);
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListPartiallyQuarterly));

    buildQuery =
        '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kHalfYearly"';
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListPartiallyHalfYearly =
        dbSource.getAllocatedAccounts(buildQuery);
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListPartiallyHalfYearly));

    buildQuery = '$kColumnFullyPaid = true AND $kColumnFrequency = "$kMonthly"';
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListFullyPaid = dbSource.getAllocatedAccounts(buildQuery);
    listAllocatedAccounts.addAll(sortByDateAmount(accountListFullyPaid));

    buildQuery =
        '$kColumnFullyPaid = true AND $kColumnFrequency = "$kQuarterly"';
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListFullyPaidQuarterly =
        dbSource.getAllocatedAccounts(buildQuery);
    listAllocatedAccounts
        .addAll(sortByDateAmount(accountListFullyPaidQuarterly));

    buildQuery =
        '$kColumnFullyPaid = true AND $kColumnFrequency = "$kHalfYearly"';
    if (is3BrokenPTP != null) {
      buildQuery = "$buildQuery AND $kColumnIs3BrokenPTP = $is3BrokenPTP";
    }
    var accountListFullyPaidHalfYearly =
        dbSource.getAllocatedAccounts(buildQuery);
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
      list.sort((a, b) => (b.amount ?? 0).compareTo(a.amount ?? 0));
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
          } else if (key.toString().toLowerCase() == "$kCalendarDate") {
            // ignore
          } else {
            if (dbEntries.contains(elementValue)) {
              var columName = dbColumnName(elementValue);
              if(columName == kColumnAIC){
                buildQuery += "$columName > 0 AND amount <=0 AND currentDemand <=0 OR ";
              } else {
                buildQuery += "$columName = true OR ";
              }
            }
          }
        }

        if (buildQuery.trim().endsWith("OR")) {
          buildQuery = buildQuery.substring(0, buildQuery.length - 3);
        }

        buildQuery += " AND ";
      }

    });


    if (buildQuery.trim().endsWith("AND")) {
      buildQuery = buildQuery.substring(0, buildQuery.length - 4);
    }


    var valueOfSortBy = query?["sortby"] as String?;
    buildQuery = buildQuery.trim();
    if (valueOfSortBy?.isNotEmpty ?? false) {
      if (buildQuery.isNotEmpty && !buildQuery.endsWith("AND")) {
        buildQuery += " AND ${sortBy(valueOfSortBy)}";
      } else {
        buildQuery += sortBy(valueOfSortBy);
      }
    }
    if (buildQuery.trim().endsWith("AND")) {
      buildQuery = buildQuery.substring(0, buildQuery.length - 4);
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
