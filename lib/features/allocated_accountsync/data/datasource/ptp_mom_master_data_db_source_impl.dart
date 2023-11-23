import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_config_collections_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:realm/realm.dart";

abstract class PTPMOMMasterDataDBSource {
  bool storeDispositionData(List<PTPMOMDispositionDataDB> dispositionDb);
  bool storeConfigCollectionsData(
      List<PTPMOMConfigCollectionsDataDB> configCollectionsDb);
  List<PTPMOMDispositionDataDB> getDispositionData();
  List<PTPMOMConfigCollectionsDataDB> getConfigCollectionsData();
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
            ConfigurationsResponseListDataDB.schema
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
}
