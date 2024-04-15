void main() {}

/*
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";
import "package:realm/realm.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late AllocatedAccountSyncDBSourceImpl dbSourceImpl;
  setUp(() {
    mockRealm = MockRealm();
    dbSourceImpl =
        AllocatedAccountSyncDBSourceImpl(realm: mockRealm, buildNumber: 0);
  });
  tearDown(() {
    mockRealm.close();
  });

  test("storeAllocatedAccounts", () {
    List<AllocatedAccountDB> accounts = [];
    var result = dbSourceImpl.storeAllocatedAccounts(accounts);
    expect(result, false);
  });

  test("clearAllocatedAccountsOldThan", () {
    DateTime date = DateTime.now();
    MockRealmResults<AllocatedAccountDB> mockResults = MockRealmResults<AllocatedAccountDB>();
    when(() => mockRealm.query<AllocatedAccountDB>(r"syncDate < $0", [date]))
        .thenAnswer((_) => mockResults);
    when(() => mockResults.toList()).thenReturn([]);

    var result = dbSourceImpl.clearAllocatedAccountsOldThan(date);
    expect(result, true);
  });
}
*/
