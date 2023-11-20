import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_person_contact_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_proof_of_visit_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_vehicle_with_data_db.dart";
import "package:mocktail/mocktail.dart";
import "package:realm/realm.dart";

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late PTPMOMMasterDataDBSourceImpl dbSourceImpl;
  late MockRealmResults<PTPMOMDispositionDataDB> dispositionMockResults;
  late MockRealmResults<PersonContactDataDB> personContactMockResults;
  late MockRealmResults<vehicleWithDataDB> vehicleWithMockResults;
  late MockRealmResults<ProofOfVisitDataDB> proofOfVisitMockResults;
  setUp(() {
    mockRealm = MockRealm();
    dbSourceImpl = PTPMOMMasterDataDBSourceImpl(mockRealm);
    dispositionMockResults = MockRealmResults<PTPMOMDispositionDataDB>();
    personContactMockResults = MockRealmResults<PersonContactDataDB>();
    vehicleWithMockResults = MockRealmResults<vehicleWithDataDB>();
    proofOfVisitMockResults = MockRealmResults<ProofOfVisitDataDB>();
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

  test("StoreProofOfVisitData", () {
    List<ProofOfVisitDataDB> accounts = [];
    var result = dbSourceImpl.storeProofOfVisitData(accounts);
    expect(result, true);
  });

  test("getDispositionData", () {
    when(() => mockRealm.all<PTPMOMDispositionDataDB>())
        .thenAnswer((_) => dispositionMockResults);
    when(() => dispositionMockResults.toList()).thenReturn([]);
    final result = dbSourceImpl.getDispositionData();
    expect(result, isA<List<PTPMOMDispositionDataDB>>());
  });

  test("getPersonContactData", () {
    when(() => mockRealm.all<PersonContactDataDB>())
        .thenAnswer((_) => personContactMockResults);
    when(() => personContactMockResults.toList()).thenReturn([]);
    final result = dbSourceImpl.getPersonContactData();
    expect(result, isA<List<PersonContactDataDB>>());
  });

  test("getStoreVehicleWithData", () {
    when(() => mockRealm.all<vehicleWithDataDB>())
        .thenAnswer((_) => vehicleWithMockResults);
    when(() => vehicleWithMockResults.toList()).thenReturn([]);
    final result = dbSourceImpl.getVehicleWithData();
    expect(result, isA<List<vehicleWithDataDB>>());
  });
  test("getProofOfVisitData", () {
    when(() => mockRealm.all<ProofOfVisitDataDB>())
        .thenAnswer((_) => proofOfVisitMockResults);
    when(() => proofOfVisitMockResults.toList()).thenReturn([]);
    final result = dbSourceImpl.getProofOfVisitData();
    expect(result, isA<List<ProofOfVisitDataDB>>());
  });
}
