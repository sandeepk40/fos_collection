import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/allocated_account_offline_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/allocated_accountsync_repository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/allocated_account_offline_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/allocated_accountsync_api.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:network/repository/models/result.dart";

import "../../mock_data/mock_inbound_sync.dart";

class MockAllocatedAccountSyncApi extends Mock
    implements AllocatedAccountSyncApi {}

class MockPaymentHistoryApi extends Mock implements PaymentHistoryApi {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {}

void main() {
  late AllocatedAccountSyncRepositoryImpl repositoryImpl;
  late MockAllocatedAccountSyncApi mockApi;
  late MockAllocatedAccountSyncDBSource mockDBSource;
  late MockPaymentHistoryApi mockPaymentHistoryApi;

  setUp(() {
    mockApi = MockAllocatedAccountSyncApi();
    mockDBSource = MockAllocatedAccountSyncDBSource();
    mockPaymentHistoryApi = MockPaymentHistoryApi();
    repositoryImpl = AllocatedAccountSyncRepositoryImpl(
      mockApi,
      mockPaymentHistoryApi,
      mockDBSource,
    );
  });

  test("fetchAllocatedAccountsForOffline, success case", () async {
    // Arrange
    AllocatedAccountOfflineResp allocatedAccountOfflineResp =
        AllocatedAccountOfflineResp.fromJson(
            allocatedAccountOfflineRespMapSuccess);

    var response = AllocatedAccountOfflineResp(
        status: "success",
        offlineData: AllocatedAccountOfflineData(
            allocatedAccounts:
                allocatedAccountOfflineResp.offlineData?.allocatedAccounts,
            totalCount: 100));
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        lastSyncDate: null,
        pageNumber: 0,
        pageSize: 50,
        isOffline: true)).thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(true));

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(null, 0, 50);
    // Expect
    verify(() => mockDBSource.storeAllocatedAccounts(any()));
    expect(result.status, Status.Success);
    expect(
        (result as Success<AllocatedAccountOfflineDataEntity>).data,
        AllocatedAccountOfflineDataEntity(
            allocatedAccountsCounts: 5,
            totalCount: response.offlineData?.totalCount));
  });

  test("fetchAllocatedAccountsForOffline, failure => Storage Failure",
      () async {
    // Arrange
    var response = AllocatedAccountOfflineResp(
      status: "success",
      offlineData: AllocatedAccountOfflineData(
        allocatedAccounts: [],
        totalCount: 100,
      ),
    );
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        lastSyncDate: null,
        pageNumber: 0,
        pageSize: 50,
        isOffline: true)).thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(false));

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(null, 0, 50);
    // Expect
    verify(() => mockDBSource.storeAllocatedAccounts(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Storage Failure");
  });

  test("fetchAllocatedAccountsForOffline, failure => Not Sure", () async {
    // Arrange
    AllocatedAccountOfflineResp response = AllocatedAccountOfflineResp.fromJson(
        allocatedAccountOfflineRespMapFailure);
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        lastSyncDate: null,
        pageNumber: 0,
        pageSize: 50,
        isOffline: true)).thenAnswer((_) => Future.value(response));

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(null, 0, 50);
    // Expect
    verifyNever(() => mockDBSource.storeAllocatedAccounts(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Technical error occurred");
  });

  test("fetchAllocatedAccountsForOffline, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        lastSyncDate: null,
        pageNumber: 0,
        pageSize: 50,
        isOffline: true)).thenAnswer((_) => throw Exception("Api Error"));

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(null, 0, 50);
    // Expect
    verifyNever(() => mockDBSource.storeAllocatedAccounts(any()));
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Exception: Api Error");
  });

  test("fetchAllocatedAccountsForOffline, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        lastSyncDate: null,
        pageNumber: 0,
        pageSize: 50,
        isOffline: true)).thenAnswer((_) => throw Error());

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(null, 0, 50);
    // Expect
    verifyNever(() => mockDBSource.storeAllocatedAccounts(any()));
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Instance of 'Error'");
  });

  test("clearOutDatedAccountsFromDB", () async {
    // Arrange
    when(() => mockDBSource.clearAllocatedAccountsOldThan(any()))
        .thenAnswer((_) => Future.value(true));

    // Act
    bool result =
        await repositoryImpl.clearOutDatedAccountsFromDB(DateTime.now());
    // Expect
    verify(() => mockDBSource.clearAllocatedAccountsOldThan(any()));
    expect(result, true);
  });
}
