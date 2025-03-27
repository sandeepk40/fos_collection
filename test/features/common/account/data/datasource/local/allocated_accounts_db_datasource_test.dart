import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:mocktail/mocktail.dart";

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {
  @override
  Future<bool> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) {
    return Future.value(true);
  }

  @override
  int getLinkedLoanCountFromAllocatedAccountDB(String hpaNo, String clusterId) {
    return 1;
  }
}

class MockAllocatedAccountsDbDataSource extends Mock
    implements AllocatedAccountsDbDataSource {}

// class MockRealmResults<T> extends Mock implements RealmResults<T> {}

void main() {
  group("Allocated Accounts Local Db DataSource", () {
    late AllocatedAccountsDbDataSourceImpl dataSource;
    late MockAllocatedAccountSyncDBSource mockDBSource;
    late List<AllocatedAccountDB> mockResults;

    setUp(() {
      mockDBSource = MockAllocatedAccountSyncDBSource();
      mockResults = <AllocatedAccountDB>[];
      dataSource = AllocatedAccountsDbDataSourceImpl(dbSource: mockDBSource);

      when(() => mockDBSource.getAllocatedAccounts(
              "$kColumnUnpaidMonth != true AND $kColumnPartiallyPaid != true AND $kColumnFullyPaid != true"))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              "$kColumnUnpaidMonth != true AND $kColumnPartiallyPaid != true AND $kColumnFullyPaid != true AND $kColumnIs3BrokenPTP = false"))
          .thenAnswer((_) => mockResults);
    });

    test("fetchAccountListing should return a list of AllocatedAccountDB", () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;
      final mockAccountList = [];

      when(() => mockDBSource.getAllocatedAccounts("unpaidThisMonth = true"))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kMonthly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kQuarterly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kHalfYearly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnFullyPaid = true AND $kColumnFrequency = "$kMonthly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnFullyPaid = true AND $kColumnFrequency = "$kQuarterly"'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnFullyPaid = true AND $kColumnFrequency = "$kHalfYearly"'))
          .thenAnswer((_) => mockResults);

      // when(() => mockResults.toList()).thenReturn([]);
      // Act
      final result =
          dataSource.fetchAccountListing(currentPage, itemsPerPage, null);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, equals(mockAccountList));
    });

    test(
        "fetchAccountListing with brokenPTP true should return a list of AllocatedAccountDB",
        () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;
      final mockAccountList = [];

      when(() => mockDBSource.getAllocatedAccounts(
              "unpaidThisMonth = true AND $kColumnIs3BrokenPTP = false"))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kMonthly" AND $kColumnIs3BrokenPTP = false'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kQuarterly" AND $kColumnIs3BrokenPTP = false'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnPartiallyPaid = true AND $kColumnFrequency = "$kHalfYearly" AND $kColumnIs3BrokenPTP = false'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnFullyPaid = true AND $kColumnFrequency = "$kMonthly" AND $kColumnIs3BrokenPTP = false'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnFullyPaid = true AND $kColumnFrequency = "$kQuarterly" AND $kColumnIs3BrokenPTP = false'))
          .thenAnswer((_) => mockResults);

      when(() => mockDBSource.getAllocatedAccounts(
              '$kColumnFullyPaid = true AND $kColumnFrequency = "$kHalfYearly" AND $kColumnIs3BrokenPTP = false'))
          .thenAnswer((_) => mockResults);

      // when(() => mockResults.toList()).thenReturn([]);
      // Act
      final result = dataSource.fetchAccountListing(
          currentPage, itemsPerPage, null,
          is3BrokenPTP: false);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, equals(mockAccountList));
    });
    test(
        "fetchAccountListing with calendarDate should return a list of AllocatedAccountDB",
        () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;
      final mockAccountList = [];

      when(() => mockDBSource.getAllocatedAccountsForCalenderDate(any()))
          .thenAnswer((_) => mockResults);

      // Act
      final result = dataSource.fetchAccountListing(
          currentPage, itemsPerPage, null,
          calendarDate: "2024-11-8");
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, equals(mockAccountList));
    });
    test(
        "fetchAccountListing should return an empty list if no data is available",
        () {
      // Arrange
      final mockAccountList = [
        AllocatedAccountDB("", DateTime.now(), amount: 10, accountStatus: "PD"),
        AllocatedAccountDB("", DateTime.now(), amount: 20, accountStatus: "BD")
      ];
      // Act
      final result = dataSource.sortByDateAmount(mockAccountList);
      // Assert
      expect(result.isNotEmpty, equals(true));
    });

    test("fetchAccountListing when query is not null", () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;

      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      Map<String, String?> mapFilters = <String, String?>{};
      mapFilters.putIfAbsent("CollectionStatus", () => "New Allocations");
      mapFilters.putIfAbsent("Ageing", () => "3");
      mapFilters.putIfAbsent("Rollrate", () => "Forward flow");
      mapFilters.putIfAbsent("Actions", () => "Pre-Approved settlement offer");
      mapFilters.putIfAbsent("frequencyOfPayments", () => "Monthly");
      mapFilters.putIfAbsent("riskRating", () => "riskRating");
      mapFilters.putIfAbsent("sortby", () => "Due date (Ascending)");
      allocatedAccountsReqEntity.pageSize = 10;
      allocatedAccountsReqEntity.pageNumber = 1;
      allocatedAccountsReqEntity.searchText = "";
      allocatedAccountsReqEntity.filterSortAttributes = mapFilters;

      // when(() => mockResults.toList()).thenReturn([]);

      Map<String, String?>? query = allocatedAccountsReqEntity
          .filterSortAttributes
          ?.cast<String, String?>();

      when(() => mockDBSource.getAllocatedAccounts(any()))
          .thenAnswer((_) => mockResults);
      // Act
      final result =
          dataSource.fetchAccountListing(currentPage, itemsPerPage, query);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, isEmpty);
    });

    test(
        "fetchAccountListing with Due day (Ascending) Sort and Different Ages 3, 4-12,18+",
        () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;

      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      Map<String, String?> mapFilters = <String, String?>{};
      mapFilters.putIfAbsent("CollectionStatus", () => "New Allocations");
      mapFilters.putIfAbsent("Ageing", () => "3, 4-12,18+");
      mapFilters.putIfAbsent("Rollrate", () => "Forward flow");
      mapFilters.putIfAbsent("Actions", () => "Pre-Approved settlement offer");
      mapFilters.putIfAbsent("frequencyOfPayments", () => "Monthly");
      mapFilters.putIfAbsent("sortBy", () => "Due day (Ascending)");
      allocatedAccountsReqEntity.pageSize = 10;
      allocatedAccountsReqEntity.pageNumber = 1;
      allocatedAccountsReqEntity.searchText = "";
      allocatedAccountsReqEntity.filterSortAttributes = mapFilters;

      // when(() => mockResults.toList()).thenReturn([]);

      Map<String, String?>? query = allocatedAccountsReqEntity
          .filterSortAttributes
          ?.cast<String, String?>();

      when(() => mockDBSource.getAllocatedAccounts(any()))
          .thenAnswer((_) => mockResults);
      // Act
      final result =
          dataSource.fetchAccountListing(currentPage, itemsPerPage, query);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, isEmpty);
    });

    test(
        "fetchAccountListing with Ageing (High to low) Sort and Different Ages 3, 4-12,18+",
        () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;

      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      Map<String, String?> mapFilters = <String, String?>{};
      mapFilters.putIfAbsent("CollectionStatus", () => "New Allocations");
      mapFilters.putIfAbsent("Ageing", () => "3, 4-12,18+");
      mapFilters.putIfAbsent("Rollrate", () => "Forward flow");
      mapFilters.putIfAbsent("Actions", () => "Pre-Approved settlement offer");
      mapFilters.putIfAbsent("frequencyOfPayments", () => "Monthly");
      mapFilters.putIfAbsent("sortBy", () => "Ageing (High to low)");
      allocatedAccountsReqEntity.pageSize = 10;
      allocatedAccountsReqEntity.pageNumber = 1;
      allocatedAccountsReqEntity.searchText = "";
      allocatedAccountsReqEntity.filterSortAttributes = mapFilters;

      // when(() => mockResults.toList()).thenReturn([]);

      Map<String, String?>? query = allocatedAccountsReqEntity
          .filterSortAttributes
          ?.cast<String, String?>();

      when(() => mockDBSource.getAllocatedAccounts(any()))
          .thenAnswer((_) => mockResults);
      // Act
      final result =
          dataSource.fetchAccountListing(currentPage, itemsPerPage, query);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, isEmpty);
    });

    test(
        "fetchAccountListing with Total Overdue Amount (High to low) Sort and Different Ages 3, 4-12,18+",
        () {
      // Arrange
      const currentPage = 1;
      const itemsPerPage = 10;

      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      Map<String, String?> mapFilters = <String, String?>{};
      mapFilters.putIfAbsent("CollectionStatus", () => "New Allocations");
      mapFilters.putIfAbsent("Ageing", () => "3, 4-12,18+");
      mapFilters.putIfAbsent("Rollrate", () => "Forward flow");
      mapFilters.putIfAbsent("Actions", () => "Pre-Approved settlement offer");
      mapFilters.putIfAbsent("frequencyOfPayments", () => "Monthly");
      mapFilters.putIfAbsent(
          "sortBy", () => "Total Overdue Amount (High to low)");
      allocatedAccountsReqEntity.pageSize = 10;
      allocatedAccountsReqEntity.pageNumber = 1;
      allocatedAccountsReqEntity.searchText = "";
      allocatedAccountsReqEntity.filterSortAttributes = mapFilters;

      // when(() => mockResults.toList()).thenReturn([]);

      Map<String, String?>? query = allocatedAccountsReqEntity
          .filterSortAttributes
          ?.cast<String, String?>();

      when(() => mockDBSource.getAllocatedAccounts(any()))
          .thenAnswer((_) => mockResults);
      // Act
      final result =
          dataSource.fetchAccountListing(currentPage, itemsPerPage, query);
      // Assert
      expect(result, isA<List<AllocatedAccountDB>>());
      expect(result, isEmpty);
    });

    test(
      "fetchAccountListing with Search Data",
      () {
        // Arrange
        const currentPage = 1;
        const itemsPerPage = 10;

        AllocatedAccountsReqEntity allocatedAccountsReqEntity =
            AllocatedAccountsReqEntity();
        allocatedAccountsReqEntity.searchText = "LOREM123456354";

        // when(() => mockResults.toList()).thenReturn([]);
        // Mocking the query method to return mockResults
        when(() => mockDBSource.getAllocatedAccounts(
                "$kColumnFirstName CONTAINS[c] \$0 OR $kColumnMiddleName CONTAINS[c] \$0 OR $kColumnLastName CONTAINS[c] \$0 OR "
                "$kColumnHPANumber == \$0 OR $kColumnVehicleRegNumber == \$0 ",
                [
                  allocatedAccountsReqEntity.searchText
                ])).thenAnswer((_) => mockResults);
        // Act
        final result = dataSource.fetchAccountListing(
          currentPage,
          itemsPerPage,
          null,
          searchText: allocatedAccountsReqEntity.searchText,
        );

        // Assert
        expect(result, isA<List<AllocatedAccountDB>>());
        expect(result, isEmpty);
      },
    );

    test(
      "fetchAccountListing with Search Customer Name",
      () {
        // Arrange
        const currentPage = 1;
        const itemsPerPage = 10;

        AllocatedAccountsReqEntity allocatedAccountsReqEntity =
            AllocatedAccountsReqEntity();
        allocatedAccountsReqEntity.searchText = "LOREM123456354";

        when(() => mockDBSource.getAllocatedAccounts(
                "$kColumnFirstName CONTAINS[c] \$0 OR $kColumnMiddleName CONTAINS[c] \$0 OR $kColumnLastName CONTAINS[c] \$0 OR "
                "$kColumnHPANumber == \$0 OR $kColumnVehicleRegNumber == \$0 ",
                [
                  allocatedAccountsReqEntity.searchText
                ])).thenAnswer((_) => mockResults);
        // Act
        final result = dataSource.fetchAccountListing(
          currentPage,
          itemsPerPage,
          null,
          searchText: allocatedAccountsReqEntity.searchText,
        );

        // Assert
        expect(result, isA<List<AllocatedAccountDB>>());
        expect(result, isEmpty);
      },
    );
  });
}
