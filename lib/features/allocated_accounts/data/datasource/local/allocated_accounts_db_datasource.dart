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



    if (query?.isNotEmpty ?? true){
      var formQuery = formQueryString(query);
      if(formQuery != null){
        var accountList = realm
            .all<AllocatedAccountDB>()
            .query(formQuery)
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

  String? formQueryString(Map? query) {

    String formedQuery = "";
    if (query?.isNotEmpty ?? true) {
      if (query?.containsKey('CollectionStatus') ?? false) {
        var selectedCollectionStatus = query!['CollectionStatus'] as String?;
        var stringStatuses = selectedCollectionStatus?.split(
            ","); // 9 available

        if (stringStatuses?.contains('New Allocation') ?? false) {
          formedQuery += "newAllocation == 'true' OR ";
        }

        if (stringStatuses?.contains('Open PTP') ?? false) {
          formedQuery += "openPTP == true OR ";
        }

        if (stringStatuses?.contains('New Allocation') ?? false) {
          formedQuery += "newAllocation == true OR ";
        }


        if (stringStatuses?.contains('Broken PTP') ?? false) {
          formedQuery += "brokenPTP == true OR ";
        }

        if (stringStatuses?.contains('NPA by Definition (NBD)') ?? false) {
          formedQuery += "nbd == true  OR ";
        }

        if (stringStatuses?.contains('Fully Paid') ?? false) {
          formedQuery += "fullyPaid == true OR ";
        }

        if (stringStatuses?.contains('Partially Paid') ?? false) {
          formedQuery += "partiallyPaid == true OR ";
        }

        if(stringStatuses?.contains('Partially Paid') ?? false) {
          formedQuery += "partiallyPaid == true OR ";
        }
        
        if(stringStatuses?.contains('Unpaid for this month') ?? false) {
          formedQuery += "unpaidThisMonth == true OR ";
        }

        if(stringStatuses?.contains('Last 2 months no movement') ?? false) {
          formedQuery += "lastTwoMonthNoMovement == true OR ";
        }

        if(stringStatuses?.contains('Last 3 months no movement') ?? false) {
          formedQuery += "lastThreeMonthNoMovement == true OR ";
        }

        if(stringStatuses?.contains('Supervisor Visit Needed') ?? false) {
          formedQuery += "supervisorVisitNeeded == true OR ";
        }
      }

      if(formedQuery.endsWith("OR ")){
        formedQuery = formedQuery.substring(0,formedQuery.length -3);
      }



/*
      "0",
      "1",
      "2",
      "3",
      "4-12",
      "13-18",
      "18+"
      if (query?.containsKey('Ageing') ?? false) {
        var selectedAgeing = query!['Ageing'] as String?;
        var stringAgeing = selectedAgeing?.split(",");
        var queryString ="";
        stringAgeing?.forEach((element) {
          if( element.contains("-")){
            var range = element.split("-");
            int startRange = range[0] as int;
            int endRange = range[1] as int;
            var ranges = List<int>.generate(startRange - endRange, (i) => startRange);
            queryString += " ${ranges.join(",")}";
            formedQuery += "";
          }
          else if (element.contains("+")){

          }
          else{

          }
        });



      }

      }

      if (query?.containsKey('Rollrate') ?? false) {
        var selectedCollectionStatus = query!['Rollrate'] as String?;
        var stringStatuses = selectedCollectionStatus?.split(
            ","); // 9 available
        formedQuery = +"${}"
      }

      if (query?.containsKey('Actions') ?? false) {
        var selectedCollectionStatus = query!['Actions'] as String?;
        var stringStatuses = selectedCollectionStatus?.split(
            ","); // 9 available
        formedQuery = +"${}"
      }

      if (query?.containsKey('frequencyOfPayments') ?? false) {
        var selectedCollectionStatus = query!['frequencyOfPayments'] as String?;
        var stringStatuses = selectedCollectionStatus?.split(
            ","); // 9 available
        formedQuery = +"${}"
      }

      if (query?.containsKey('RiskRating') ?? false) {
        var selectedCollectionStatus = query!['RiskRating'] as String?;
        var stringStatuses = selectedCollectionStatus?.split(
            ","); // 9 available
        formedQuery = +"${}"
      }


      if (query?.containsKey('sortBy') ?? false) {
        var selectedCollectionStatus = query!['sortBy'] as String?;
        var stringStatuses = selectedCollectionStatus?.split(
            ","); // 9 available
        formedQuery = +"${}"
      }

      query?.forEach((index, selectedOptions) {
        formedQuery += "${selectedOptions.value} = true ";
        if (index != query.length) formedQuery += "OR ";
      });*/
      return formedQuery;
    }

  }
}
