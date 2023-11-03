import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:mocktail/mocktail.dart';
import 'package:realm/realm.dart';

class MockRealm extends Mock implements Realm {}

class MockAllocatedAccountsDbDataSource extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  late MockRealm mockRealm;
  late MockAllocatedAccountsDbDataSource mockAllocatedAccountsDbDataSource;
  late AllocatedAccountsDbDataSourceImpl allocatedAccountsDbDataSourceImpl;

  setUp(() {
    mockRealm = MockRealm();
    mockAllocatedAccountsDbDataSource = MockAllocatedAccountsDbDataSource();
    allocatedAccountsDbDataSourceImpl =
        AllocatedAccountsDbDataSourceImpl(mockRealm);
  });

  group('AllocatedAccountsDbDataSourceImpl', () {
    late AllocatedAccountsDbDataSourceImpl dataSource;
    late MockRealm mockRealm;
    late MockRealmResults<AllocatedAccountDB> mockResults;
    setUp(() {
      mockRealm = MockRealm();
      mockResults = MockRealmResults<AllocatedAccountDB>();
      dataSource = AllocatedAccountsDbDataSourceImpl(mockRealm);
    });
    test('fetchAccountListing should return a list of AllocatedAccountDB', () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;
      final mockAccountList = [];
      when(() => mockRealm.query<AllocatedAccountDB>('unpaidThisMonth = true'))
          .thenAnswer((_) => mockResults);

      when(() => mockRealm.query<AllocatedAccountDB>(
              'partiallyPaid = true AND frequency = "Monthly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockRealm.query<AllocatedAccountDB>(
              'partiallyPaid = true AND frequency = "Quartely"'))
          .thenAnswer((_) => mockResults);

      when(() => mockRealm.query<AllocatedAccountDB>(
              'partiallyPaid = true AND frequency = "Half-yearly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockRealm.query<AllocatedAccountDB>(
              'fullyPaid = true AND frequency = "Monthly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockRealm.query<AllocatedAccountDB>(
              'fullyPaid = true AND frequency = "Quartely"'))
          .thenAnswer((_) => mockResults);

      when(() => mockRealm.query<AllocatedAccountDB>(
              'fullyPaid = true AND frequency = "Half-yearly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockResults.toList()).thenReturn([]);
      // Act
      final result = dataSource.fetchAccountListing(currentPage, itemsPerPage);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, equals(mockAccountList));
    });

    test(
        'fetchAccountListing should return an empty list if no data is available',
        () {
      // Arrange
      final mockAccountList = [
        AllocatedAccountDB('', '', 10, '', '', DateTime.now(), 'PD'),
        AllocatedAccountDB('', '', 20, '', '', DateTime.now(), 'BD'),
      ];
      // Act
      final result = dataSource.sortByDateAmount(mockAccountList);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
    });

    test(
        'fetchAccountListing should return an empty list if no data is available',
        () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;
      when(() => mockRealm.all<AllocatedAccountDB>())
          .thenAnswer((_) => mockResults);
      when(() => mockResults.toList()).thenReturn([]);
      // Act
      final result = dataSource.fetchAccountListing(currentPage, itemsPerPage);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, isEmpty);
    });
  });
}
