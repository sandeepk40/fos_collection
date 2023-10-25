// import 'package:fos_collection/core/utils/realm_helper.dart';
// import 'package:fos_collection/features/accounts/data/model/account_listing_response_model.dart';
// import 'package:realm/realm.dart';

import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_response_model.dart';

abstract class AllocatedAccountsDbDataSource {
  void saveAccountListing(List<AllocatedAccountModel> accountList);
  List<AllocatedAccountModel> fetchAccountListing();
}

class AllocatedAccountsDbDataSourceImpl extends AllocatedAccountsDbDataSource {
  // late Realm realm;

  // AccountListingDbDataSourceImpl([Realm? realmObject]) {
  //   // realm = realmObject ?? RealmHelper().openRealm();
  // }

  @override
  List<AllocatedAccountModel> fetchAccountListing()  {
    List<AllocatedAccountModel> list =[];
    // return realm.all<AccountListingModel>().toList();
    return list;
  }

  @override
  void saveAccountListing(List<AllocatedAccountModel> accountList) {
    // var list = accountList.map((account) {
    //   return AccountListingModel(
    //     // account.hpaNumber,
    //     // account.customerFirstName,
    //     // account.customerLastName,
    //     // account.riskRating,
    //     // customerMiddleName: account.customerMiddleName,
    //     // overDueDemand: account.overDueDemand,
    //     // currentDemand: account.currentDemand,
    //     // dueDate: account.dueDate,
    //     // openingDpd: account.openingDpd,
    //     // currentDpd: account.currentDpd,
    //     // isCCReferred: account.isCCReferred,
    //     // badDebtDate: account.badDebtDate,
    //     // disposalLossAmount: account.disposalLossAmount,
    //     // dlDate: account.dlDate,
    //   );
    // }).toList();

    // realm.write(() {
    //   // realm.addAll(list, update: true);
    // });
  }
}
