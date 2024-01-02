import "package:fos_collection/features/accounts/account_filter/data/datasource/local/allocated_accounts_filters_db_datasource.dart";
import "package:fos_collection/features/accounts/account_filter/data/model/allocated_accounts_filters_db.dart";
import "package:test/test.dart";
import "package:mocktail/mocktail.dart";
import "package:realm/realm.dart";

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late AllocatedAccountsFiltersDbDataSource dbDataSource;

  setUp(() {
    mockRealm = MockRealm();
    dbDataSource = AllocatedAccountsFiltersDbDataSourceImpl(mockRealm);
  });

  tearDown(() {
    mockRealm.close();
  });
  // NOTE:Fix It
  // test('saveFilters: empty list pass then not going to save', () {
  //   // Arrange
  //   // Act
  //   var result = dbDataSource.saveFilters([]);
  //   // Expect
  //   verifyNever(() => mockRealm.write(any()));
  //   expect(result, false);
  // });

  test("saveFilters: non empty list pass then going to save", () {
    // Arrange
    var params = [
      AllocatedAccountsFilterDB("", "", false, 0, values: [])
    ];
    when(() => mockRealm.write(any())).thenAnswer((_) => null);
    // Act
    var result = dbDataSource.saveFilters(params);
    // Expect
    expect(result, true);
  });

  test("saveFilters: non empty list pass then going to Delete and save", () {
    // Arrange
    var params = [
      AllocatedAccountsFilterDB("", "", false, 0, values: [])
    ];
    when(() => mockRealm
            .write(mockRealm.deleteAll<AllocatedAccountsFilterDB>))
        .thenAnswer((_) => null);
    // Act
    var result = dbDataSource.saveFilters(params);
    // Expect
    expect(result, true);
  });

  // test('saveFilters: empty list pass then not going to save', () {
  //   // Arrange
  //   var params = [
  //     MasterAllocatedAccountsFilterDB('', '', false, 0, values: [])
  //   ];
  //   when(() => mockRealm.write(any())).thenAnswer((_) => throw Exception());
  //
  //   // Act
  //   var result = dbDataSource.saveFilters(params);
  //   // Expect
  //   expect(result, false);
  // });

  test("fetchFilters: non empty data get from fetch filters", () {
    // Arrange
    MockRealmResults<AllocatedAccountsFilterDB> mockResults =
        MockRealmResults<AllocatedAccountsFilterDB>();
    when(() => mockRealm.all<AllocatedAccountsFilterDB>())
        .thenAnswer((_) => mockResults);
    List<AllocatedAccountsFilterDB> stubData = [
      AllocatedAccountsFilterDB(
          "CollectionStatus", "Collection Status", false, 1,
          values: [])
    ];
    when(() => mockResults.toList()).thenReturn(stubData);
    // Act
    var result = dbDataSource.fetchFilters();
    // Expect
    expect(result, stubData);
  });
}
