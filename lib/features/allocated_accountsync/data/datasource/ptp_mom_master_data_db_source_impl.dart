import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_proof_of_visit_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:realm/realm.dart";

abstract class PTPMOMMasterDataDBSource {
  bool storeDispositionData(List<PTPMOMDispositionDataDB> dispositionDb);
  bool storePersonContactData(List<PersonContactDataDB> personContactDb);
  bool storeVehicleWithData(List<vehicleWithDataDB> vehicleWithDb);
  bool storeProofOfVisitData(List<ProofOfVisitDataDB> proofOfVisitDb);
  List<PTPMOMDispositionDataDB> getDispositionData();
  List<PersonContactDataDB> getPersonContactData();
  List<vehicleWithDataDB> getVehicleWithData();
  List<ProofOfVisitDataDB> getProofOfVisitData();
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
            ProofOfVisitDataDB.schema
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

  @override
  bool storeProofOfVisitData(List<ProofOfVisitDataDB> proofOfVisitDb) {
    try {
      realm.write(() {
        realm.addAll(proofOfVisitDb, update: true);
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
  List<PersonContactDataDB> getPersonContactData() {
    var personContactList = realm.all<PersonContactDataDB>().toList();
    return personContactList;
  }

  @override
  List<vehicleWithDataDB> getVehicleWithData() {
    var vehicleWithList = realm.all<vehicleWithDataDB>().toList();
    return vehicleWithList;
  }

  @override
  List<ProofOfVisitDataDB> getProofOfVisitData() {
    var proofOfVisitList = realm.all<ProofOfVisitDataDB>().toList();
    return proofOfVisitList;
  }

}
