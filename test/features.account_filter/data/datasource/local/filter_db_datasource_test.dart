import 'package:fos_collection/features/account_filter/data/model/master_allocated_accounts_filter_db.dart';
import 'package:test/test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:realm/realm.dart';
import 'package:fos_collection/features/account_filter/data/datasource/local/filters_db_datasource.dart';

class MockRealm extends Mock implements Realm {}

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

  test('fetchFilters: non empty list pass then going to save', () {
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

  // test('fetchFilters: ', () {
  //   // Arrange
  //   when(() => mockRealm.all<MasterAllocatedAccountsFilterDB>()).thenAnswer((_) => RealmResults<MasterAllocatedAccountsFilterDB>());
  //   // Act
  //   var result = dbDataSource.fetchFilters();
  //   // Expect
  //   expect(result, []);
  // });
}
