import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:mocktail/mocktail.dart";
import "package:realm/realm.dart";

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late PTPMOMMasterDataDBSourceImpl dbSourceImpl;
  setUp(() {
    mockRealm = MockRealm();
    dbSourceImpl = PTPMOMMasterDataDBSourceImpl(mockRealm);
  });
  tearDown(() {
    mockRealm.close();
  });

  test("StoreDispositionData", () {
    List<PTPMOMDispositionDataDB> accounts = [];
    var result = dbSourceImpl.storeDispositionData(accounts);
    expect(result, true);
  });

  test("StorePersonContactData", () {
    List<PersonContactDataDB> accounts = [];
    var result = dbSourceImpl.storePersonContactData(accounts);
    expect(result, true);
  });

  test("StoreVehicleWithData", () {
    List<vehicleWithDataDB> accounts = [];
    var result = dbSourceImpl.storeVehicleWithData(accounts);
    expect(result, true);
  });
}
