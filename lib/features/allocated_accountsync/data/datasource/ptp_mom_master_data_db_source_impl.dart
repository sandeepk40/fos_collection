import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:realm/realm.dart";

abstract class PTPMOMMasterDataDBSource {
  bool storeDispositionData(List<PTPMOMDispositionDataDB> dispositionDb);
  bool storePersonContactData(List<PersonContactDataDB> personContactDb);
  bool storeVehicleWithData(List<vehicleWithDataDB> vehicleWithDb);
}

class PTPMOMMasterDataDBSourceImpl implements PTPMOMMasterDataDBSource {
  late Realm realm;

  PTPMOMMasterDataDBSourceImpl([Realm? realmObject]) {
    realm = realmObject ??
        Realm(Configuration.local(
          [
            PTPMOMDispositionDataDB.schema,
            PTPMOMSubDispositionDataDB.schema,
            PersonContactDataDB.schema,
            vehicleWithDataDB.schema,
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
  bool storePersonContactData(List<PersonContactDataDB> personContactDb) {
    try {
      realm.write(() {
        realm.addAll(personContactDb, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  bool storeVehicleWithData(List<vehicleWithDataDB> vehicleWithDb) {
    try {
      realm.write(() {
        realm.addAll(vehicleWithDb, update: true);
      });
      return true;
    } catch (err) {
      return false;
    }
  }
}
