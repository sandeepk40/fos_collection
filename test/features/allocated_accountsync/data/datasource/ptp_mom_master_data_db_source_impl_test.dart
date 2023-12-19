import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_config_collections_data_db.dart";
import "package:fos_collection/features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "package:mocktail/mocktail.dart";
import "package:realm/realm.dart";

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late PTPMOMMasterDataDBSourceImpl dbSourceImpl;
  late MockRealmResults<PTPMOMDispositionDataDB> dispositionMockResults;
  late MockRealmResults<PTPMOMConfigCollectionsDataDB> configCollectionsMockResults;
  setUp(() {
    mockRealm = MockRealm();
    dbSourceImpl = PTPMOMMasterDataDBSourceImpl(realm: mockRealm);
    dispositionMockResults = MockRealmResults<PTPMOMDispositionDataDB>();
    configCollectionsMockResults = MockRealmResults<PTPMOMConfigCollectionsDataDB>();
  });
  tearDown(() {
    mockRealm.close();
  });

  test("StoreDispositionData", () {
    List<PTPMOMDispositionDataDB> accounts = [];
    var result = dbSourceImpl.storeDispositionData(accounts);
    expect(result, true);
  });

  test("StoreConfigCollectionsData", () {
    List<PTPMOMConfigCollectionsDataDB> accounts = [];
    var result = dbSourceImpl.storeConfigCollectionsData(accounts);
    expect(result, true);
  });


  test("getDispositionData", () {
    when(() => mockRealm.all<PTPMOMDispositionDataDB>())
        .thenAnswer((_) => dispositionMockResults);
    when(() => dispositionMockResults.toList()).thenReturn([]);
    final result = dbSourceImpl.getDispositionData();
    expect(result, isA<List<PTPMOMDispositionDataDB>>());
  });

  test("getConfigCollectionsData", () {
    when(() => mockRealm.all<PTPMOMConfigCollectionsDataDB>())
        .thenAnswer((_) => configCollectionsMockResults);
    when(() => configCollectionsMockResults.toList()).thenReturn([]);
    final result = dbSourceImpl.getConfigCollectionsData();
    expect(result, isA<List<PTPMOMConfigCollectionsDataDB>>());
  });

}
