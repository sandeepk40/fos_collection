import 'package:fos_collection/features/account_filter/data/model/master_allocated_accounts_filter_db.dart';
import 'package:test/test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:realm/realm.dart';
import 'package:fos_collection/features/account_filter/data/datasource/local/filters_db_datasource.dart';

class MockRealm extends Mock implements Realm {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late FiltersDbDataSource dbDataSource;

  setUp(() {
    mockRealm = MockRealm();
    dbDataSource = FiltersDbDataSourceImpl(mockRealm);
  });

  tearDown(() {
    mockRealm.close();
  });

  test('saveFilters: empty list pass then not going to save', () {
    // Arrange
    // Act
    var result = dbDataSource.saveFilters([]);
    // Expect
    verifyNever(() => mockRealm.write(any()));
    expect(result, false);
  });

  test('saveFilters: non empty list pass then going to save', () {
    // Arrange
    var params = [
      MasterAllocatedAccountsFilterDB('', '', false, 0, values: [])
    ];
    when(() => mockRealm.write(any())).thenAnswer((_) => null);
    // Act
    var result = dbDataSource.saveFilters(params);
    // Expect
    expect(result, true);
  });

  test('saveFilters: non empty list pass then going to Delete and save', () {
    // Arrange
    var params = [
      MasterAllocatedAccountsFilterDB('', '', false, 0, values: [])
    ];
    when(() => mockRealm
            .write(mockRealm.deleteAll<MasterAllocatedAccountsFilterDB>))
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

  test('fetchFilters: non empty data get from fetch filters', () {
    // Arrange
    MockRealmResults<MasterAllocatedAccountsFilterDB> mockResults =
        MockRealmResults<MasterAllocatedAccountsFilterDB>();
    when(() => mockRealm.all<MasterAllocatedAccountsFilterDB>())
        .thenAnswer((_) => mockResults);
    List<MasterAllocatedAccountsFilterDB> stubData = [
      MasterAllocatedAccountsFilterDB(
          'CollectionStatus', 'Collection Status', false, 1,
          values: [])
    ];
    when(() => mockResults.toList()).thenReturn(stubData);
    // Act
    var result = dbDataSource.fetchFilters();
    // Expect
    expect(result, stubData);
  });
}
