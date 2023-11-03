
import 'package:fos_collection/core/constants/app_constants.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:realm/realm.dart';

abstract class AllocatedAccountsDbDataSource {
  List<AllocatedAccountDB> fetchAccountListing(
      int currentPage, int itemsPerPage, Map? filterSortSearch,
      {String? searchText});
}

class AllocatedAccountsDbDataSourceImpl extends AllocatedAccountsDbDataSource {
  late Realm realm;
  final Map<String, String> mapFilterFieldAndValues = {
    'afc':'AFC',
    'rollBack': 'Rollback',
    'openPTP' :'Open PTP',
    'brokenPTP': 'Broken PTP',
    'newAllocation':'New Allocations',
    'followUp':'Follow Up',
    'nbd': 'NPA by Definition (NBD)',
    'fullyPaid':'Fully Paid',
    'forwardFlow': 'Forward flow',
    'unpaidThisMonth': 'Unpaid for this month',
    'normalised':  'Normal flow',
    'supervisorVisitNeeded': 'Supervisor Visit Needed',
    'preApprovedSettlementOffer':'Pre-Approved settlement offer',
    'approvedSettlement': 'Settlement approved',
    'legalInitiated':   'Legal initiated',
    'nachActive': 'NACH Active',
    'nonStarter': 'Non Starter',
    'monthOnBook36':'30+6 Month on Book',
    'stabilised':'Stabilized',
    'partiallyPaid':'Partially Paid',
    'lastTwoMonthNoMovement': 'Last 2 months no movement',
    'frequency': 'Frequency of payments',
    'lastThreeMonthNoMovement': 'Last 3 months no movement'
  };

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
  List<AllocatedAccountDB> fetchAccountListing(int currentPage,
      int itemsPerPage, Map? query,{String? searchText}) {
    if (query!= null && query.isNotEmpty ?? true) {
      var formedQuery = buildQuery(query);
      if(formedQuery?.isNotEmpty ?? false) {
        final filteredResult = realm
            .query<AllocatedAccountDB>(formedQuery!)
            .toList();
        return filteredResult;
      }
    }
    if (searchText != null && searchText.isNotEmpty) {
      final filteredResult = realm.query<AllocatedAccountDB>(
        'hpaNumber == \$0 OR vehicleRegNumber == \$0 LIMIT(1)',
        [searchText],
      ).toList();
      return filteredResult;
    }
    var accountList = realm
        .all<AllocatedAccountDB>()
        .toList();
    return accountList;

  }

  String? buildQuery(Map? query) {
    String buildQuery ="";
    var queryEntries = query?.values;
    var dbEntries = mapFilterFieldAndValues.values;
    query?.forEach((key, value) {
      if(value != null) {
        var valueList = value.toString().split(",");
        valueList.forEach((element) {
          var elementValue = element.trim();
          if (key.toString().toLowerCase() == "riskRating".toLowerCase()) {
            buildQuery += "riskRating = '$elementValue' OR ";
          }
          else if (key.toString().toLowerCase() == "frequencyOfPayments".toLowerCase()) {
            buildQuery += "frequency = '$elementValue' OR ";
          }
          else if (key.toString().toLowerCase() == "ageing") {
            buildQuery += formRange("ageing", elementValue);
          }
          else if (key.toString().toLowerCase() == "sortby") {
            // ignore
          }
          else {
            if (dbEntries.contains(elementValue)) {
              var columName = dbColumnName(elementValue);
              buildQuery += "$columName = true OR ";
            }
          }
        });
      }
    });

    if(buildQuery.endsWith("OR ")){
      buildQuery = buildQuery.substring(0,buildQuery.length -3);
    }
    var valueOfSortBy = query?["sortBy"] as String?;
    if(valueOfSortBy?.isNotEmpty ?? false) {
      if (buildQuery.isNotEmpty) {
        buildQuery += " AND ${sortBy(valueOfSortBy)}";
      } else {
        buildQuery += sortBy(valueOfSortBy);
      }
    }
    return buildQuery.trim();
  }

  String dbColumnName(value)
  {
    return mapFilterFieldAndValues.keys.firstWhere((key) => mapFilterFieldAndValues[key] == value);
  }

  String formRange( columnName, value) {
    if(value.toString().contains("-")){
      var range = value.toString().split('-');
      var startRange = int.parse(range[0]);
      var endRange = int.parse(range[1]);
      var list = [for (var i = startRange; i <= endRange; i++) i];
      var queryReange =  list.join(",");
      return "$columnName IN {$queryReange} OR ";
    } else if(value.toString().contains("+")){
      var range = value.toString().replaceAll("+", "");
      var rangeInt = int.parse(range);
      return "$columnName > $rangeInt OR ";
    } else{
      var range = value.toString();
      var rangeInt = int.parse(range);
      return "$columnName == $rangeInt OR ";
    }
  }

  String sortBy(value) {
    if(value.toString().toLowerCase() == "Due date (Ascending)".toLowerCase()){
      return " TRUEPREDICATE SORT (dDate ASC)";
    } else if (value.toString().toLowerCase() == "Due day (Ascending)".toLowerCase()){
      return " TRUEPREDICATE SORT (dDay ASC)";
    } else if (value.toString().toLowerCase() == "Ageing (High to low)".toLowerCase()){
      return " TRUEPREDICATE SORT (ageing DESC)";
    } else if (value.toString().toLowerCase() == "Total Overdue Amount (High to low)".toLowerCase()) {
      return " TRUEPREDICATE SORT (amount DESC)";
    }else {
      return "";
    }
  }

}