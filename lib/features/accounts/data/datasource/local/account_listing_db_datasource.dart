import 'package:fos_collection/core/utils/realm_helper.dart';
import 'package:mfin/core/utils/realm_helper.dart';
import 'package:mfin/feature/account_listing/data/models/account_listing_response_model.dart';
import 'package:realm/realm.dart';

abstract class AccountListingDbDataSource {
  void saveAccountListing(List<AccountListingModel> accountList);
  List<AccountListingModel> fetchAccountListing();
}

class AccountListingDbDataSourceImpl extends AccountListingDbDataSource {

  late Realm realm;

  DbStatAccountDataSourceImpl([Realm? realmObject]) {
    realm = realmObject ?? RealmHelper().openRealm();
  }

  @override
  List<AccountListingModel> fetchAccountListing() {
    List<AccountListingModel> list = [];
    // return realm.all<AccountListingModel>().toList();
    return list;
  }

  @override
  void saveAccountListing(List<AccountListingModel> accountList) {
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

    realm.write(() {
      // realm.addAll(list, update: true);
    });
  }

}