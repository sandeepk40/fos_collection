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

  bool addAllReceiptNo({required List<String> allReceiptNo});

  List<CollectPaymentReceiptNoDB> getAllUnassignedReceiptNo();
}

class PTPMOMMasterDataDBSourceImpl implements PTPMOMMasterDataDBSource {
  late Realm realm;

  PTPMOMMasterDataDBSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            PTPMOMDispositionDataDB.schema,
            PTPMOMSubDispositionDataDB.schema,
            PTPMOMConfigCollectionsDataDB.schema,
            ConfigurationsResponseListDataDB.schema,
            CollectPaymentReceiptNoDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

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
  bool addAllReceiptNo({required List<String> allReceiptNo}) {
    try {
      realm.write(() => realm.addAll<CollectPaymentReceiptNoDB>(
          allReceiptNo.map((e) =>
              CollectPaymentReceiptNoDB(e, DatabaseConstants.unassigned))));
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  List<CollectPaymentReceiptNoDB> getAllUnassignedReceiptNo() {
    return realm.query<CollectPaymentReceiptNoDB>(
        "status == \$0", [DatabaseConstants.unassigned]).toList();
  }
}
