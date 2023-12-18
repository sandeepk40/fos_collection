import "../../../../core/constants/app_constants.dart";
import "../models/collect_payment_receipt_no_db.dart";
import "../models/ptp_mom_config_collections_data_db.dart";
import "../models/ptp_mom_disposition_data_db.dart";
import "package:realm/realm.dart";

abstract class PTPMOMMasterDataDBSource {
  bool storeDispositionData(List<PTPMOMDispositionDataDB> dispositionDb);

  bool storeConfigCollectionsData(
      List<PTPMOMConfigCollectionsDataDB> configCollectionsDb);

  List<PTPMOMDispositionDataDB> getDispositionData();

  List<PTPMOMConfigCollectionsDataDB> getConfigCollectionsData();

  bool addAllAutoFinReceiptNo({required List<String> allReceiptNo});

  bool updateReceiptNumbersAssigned({required String receiptNumber});

  bool addAllFinnOneReceiptNo({required List<String> allReceiptNo});

  List<CollectPaymentReceiptNoDB> getAllAutoFinUnassignedReceiptNo();

  List<CollectPaymentReceiptNoDB> getAllFinnOneUnassignedReceiptNo();
}

class PTPMOMMasterDataDBSourceImpl implements PTPMOMMasterDataDBSource {
  late Realm realm;

  PTPMOMMasterDataDBSourceImpl({required this.realm});

  @override
  bool storeDispositionData(List<PTPMOMDispositionDataDB> dispositionDb) {
    try {
      realm.write(() {
        realm.addAll(dispositionDb, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  bool storeConfigCollectionsData(
      List<PTPMOMConfigCollectionsDataDB> configCollectionsDb) {
    try {
      realm.write(() {
        realm.addAll(configCollectionsDb, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  List<PTPMOMDispositionDataDB> getDispositionData() {
    var dispositionList = realm.all<PTPMOMDispositionDataDB>().toList();
    return dispositionList;
  }

  @override
  List<PTPMOMConfigCollectionsDataDB> getConfigCollectionsData() {
    var configCollectionsList =
        realm.all<PTPMOMConfigCollectionsDataDB>().toList();
    return configCollectionsList;
  }

  @override
  bool addAllAutoFinReceiptNo({required List<String> allReceiptNo}) {
    try {
      realm.write(() => realm.addAll<CollectPaymentReceiptNoDB>(
          allReceiptNo.map((e) => CollectPaymentReceiptNoDB(
              e, DatabaseConstants.autoFin, DatabaseConstants.unassigned))));
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  bool addAllFinnOneReceiptNo({required List<String> allReceiptNo}) {
    try {
      realm.write(() => realm.addAll<CollectPaymentReceiptNoDB>(
          allReceiptNo.map((e) => CollectPaymentReceiptNoDB(
              e, DatabaseConstants.finnOne, DatabaseConstants.unassigned))));
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  List<CollectPaymentReceiptNoDB> getAllAutoFinUnassignedReceiptNo() {
    return realm.query<CollectPaymentReceiptNoDB>(
        "status == \$0 AND accountType == \$1 LIMIT(6)",
        [DatabaseConstants.unassigned, DatabaseConstants.autoFin]).toList();
  }

  @override
  List<CollectPaymentReceiptNoDB> getAllFinnOneUnassignedReceiptNo() {
    return realm.query<CollectPaymentReceiptNoDB>(
        "status == \$0 AND accountType == \$1 LIMIT(6)",
        [DatabaseConstants.unassigned, DatabaseConstants.finnOne]).toList();
  }

  @override
  bool updateReceiptNumbersAssigned({required String receiptNumber}) {
    var receiptObj = realm.find<CollectPaymentReceiptNoDB>(receiptNumber);
    try {
      realm.write(() {
        receiptObj?.status = DatabaseConstants.assigned;
      });
      return true;
    }catch(_){
      return false;
    }
  }
}
