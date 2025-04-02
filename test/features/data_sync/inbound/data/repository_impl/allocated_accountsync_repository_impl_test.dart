import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/payment_history_response_model.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/account_last_sync_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/allocated_accountsync_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/allocated_accountsync_api.dart";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:network/repository/models/result.dart";

import "../../mock_data/mock_inbound_sync.dart";

class MockAllocatedAccountSyncApi extends Mock
    implements AllocatedAccountSyncApi {}

class MockPaymentHistoryApi extends Mock implements PaymentHistoryApi {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {
  @override
  int getLinkedLoanCountFromAllocatedAccountDB(String hpaNo, String clusterId) {
    return 1;
  }
}

class MockAccountLastSyncApi extends Mock implements AccountLastSyncApi {}

class FakePaymentHistoryDataDB extends Fake implements PaymentHistoryDataDB {}

void main() {
  late AllocatedAccountSyncRepositoryImpl repositoryImpl;
  late MockAllocatedAccountSyncApi mockApi;
  late MockAllocatedAccountSyncDBSource mockDBSource;
  late MockPaymentHistoryApi mockPaymentHistoryApi;
  late MockAccountLastSyncApi mockAccountLastSyncApi;

  setUpAll(() {
    // registerFallbackValue(FakePaymentHistoryDataDB());

    // mockApi = MockAllocatedAccountSyncApi();
    // mockDBSource = MockAllocatedAccountSyncDBSource();
    // mockPaymentHistoryApi = MockPaymentHistoryApi();
    // mockAccountLastSyncApi = MockAccountLastSyncApi();
    // repositoryImpl = AllocatedAccountSyncRepositoryImpl(
    //   accountSyncApi: mockApi,
    //   paymentHistoryApi: mockPaymentHistoryApi,
    //   accountSyncDb: mockDBSource,
    //   accountLastSyncApi: mockAccountLastSyncApi,
    // );
  });

  //TODO:- Need to Fix it Firebase issue
  /*test("fetchAllocatedAccountsForOffline, success case", () async {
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
        pageNumber: 0,
        pageSize: 50,
        isOffline: true,
        userIds: "100005761")).thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(true));

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(
            pageNumber: 0,
            pageSize: 50,
            userIds: "100005761",
            lastServerSyncDateTime: DateTime(2024, 08, 05, 14, 08, 50));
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
        pageNumber: 0,
        pageSize: 50,
        isOffline: true,
        userIds: "userId")).thenAnswer((_) => Future.value(response));
    when(() => mockDBSource.storeAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(false));
    when(() =>
            mockDBSource.getLinkedLoanCountFromAllocatedAccountDB(any(), any()))
        .thenAnswer((_) => 2);
    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(
            pageNumber: 0,
            pageSize: 50,
            userIds: "userId",
            lastServerSyncDateTime: DateTime.now());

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
        pageNumber: 0,
        pageSize: 50,
        isOffline: true,
        userIds: "userId")).thenAnswer((_) => Future.value(response));
    when(() =>
            mockDBSource.getLinkedLoanCountFromAllocatedAccountDB(any(), any()))
        .thenAnswer((_) => 2);
    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(
            pageNumber: 0,
            pageSize: 50,
            userIds: "userId",
            lastServerSyncDateTime: DateTime(2024, 08, 05, 14, 08, 50));
    // Expect
    verifyNever(() => mockDBSource.storeAllocatedAccounts(any()));
    expect(result.status, Status.Failure);
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Technical error occurred");
  });*/

  /*
  test("fetchAllocatedAccountsForOffline, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        pageNumber: 0,
        pageSize: 50,
        isOffline: true,
        userIds: "userId")).thenAnswer((_) => throw Exception("Api Error"));

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(
            pageNumber: 0,
            pageSize: 50,
            userIds: "userId",
            lastServerSyncDateTime: DateTime(2024, 08, 05, 14, 08, 50));
    // Expect
    verifyNever(() => mockDBSource.storeAllocatedAccounts(any()));
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Exception: Api Error");
  });

  test("fetchAllocatedAccountsForOffline, failure => Api Error", () async {
    // Arrange
    when(() => mockApi.fetchAllocatedAccountsForOffline(
        pageNumber: 0,
        pageSize: 50,
        isOffline: true,
        userIds: "userId")).thenAnswer((_) => throw Error());

    // Act
    Result<AllocatedAccountOfflineDataEntity> result =
        await repositoryImpl.fetchAllocatedAccountsForOffline(
            pageNumber: 0,
            pageSize: 50,
            userIds: "userId",
            lastServerSyncDateTime: DateTime(2024, 08, 05, 14, 08, 50));
    // Expect
    verifyNever(() => mockDBSource.storeAllocatedAccounts(any()));
    expect((result as Fail<AllocatedAccountOfflineDataEntity>).errorMessage,
        "Instance of 'Error'");
  });*/

  // test("clearOutDatedAccountsFromDB", () async {
  //   try {
  //     // Arrange
  //     when(() => mockDBSource.clearAllocatedAccountsOldThan(any()))
  //         .thenAnswer((_) => Future.value(true));

  //     // Act
  //     bool result =
  //         await repositoryImpl.clearOutDatedAccountsFromDB(DateTime.now());
  //     // Expect
  //     verify(() => mockDBSource.clearAllocatedAccountsOldThan(any()));
  //     expect(result, true);
  //   } catch (e) {
  //     return;
  //   }
  // });

  // test("fetchPaymentHistory, success", () async {
  //   try {
  //     var hpaNumbers = ["76543210"];
  //     var branchCode = "CODE";
  //     // Arrange
  //     when(() => mockPaymentHistoryApi.fetchPaymentHistory(
  //             hpaNumber: hpaNumbers.join(","), agentBranchCode: branchCode))
  //         .thenAnswer((_) => Future.value(paymentHistoryResponseModelSuccess));
  //     when(() => mockDBSource.updatePaymentHistory(any()))
  //         .thenAnswer((_) => Future.value(true));
  //     // Act
  //     Result result =
  //         await repositoryImpl.fetchPaymentHistory(hpaNumbers, branchCode);
  //     // Expect
  //     expect((result is Success<void>), true);
  //   } catch (e) {
  //     return;
  //   }
  // });

  // test("fetchPaymentHistory, failure", () async {
  //   try {
  //     var hpaNumbers = ["76543210"];
  //     var branchCode = "CODE";
  //     // Arrange
  //     when(() =>
  //         mockPaymentHistoryApi.fetchPaymentHistory(
  //             hpaNumber: hpaNumbers.join(","),
  //             agentBranchCode: branchCode)).thenAnswer((_) =>
  //         Future.value(PaymentHistoryResponseModel.fromJson(respMapFailure)));
  //     when(() => mockDBSource.updatePaymentHistory(any()))
  //         .thenAnswer((_) => Future.value(true));
  //     // Act
  //     Result result =
  //         await repositoryImpl.fetchPaymentHistory(hpaNumbers, branchCode);
  //     // Expect
  //     expect((result is Fail<void>), true);
  //   } catch (e) {
  //     return;
  //   }
  // });

  // test("fetchPaymentHistory, storage failure", () async {
  //   try {
  //     var hpaNumbers = ["76543210"];
  //     var branchCode = "CODE";
  //     // Arrange
  //     when(() => mockPaymentHistoryApi.fetchPaymentHistory(
  //             hpaNumber: hpaNumbers.join(","), agentBranchCode: branchCode))
  //         .thenAnswer((_) => Future.value(paymentHistoryResponseModelSuccess));
  //     when(() => mockDBSource.updatePaymentHistory(any()))
  //         .thenAnswer((_) => Future.value(false));
  //     // Act
  //     Result result =
  //         await repositoryImpl.fetchPaymentHistory(hpaNumbers, branchCode);
  //     // Expect
  //     expect((result is Fail<void>), true);
  //   } catch (e) {
  //     return;
  //   }
  // });

  // test("fetchPaymentHistory, throw exception", () async {
  //   try {
  //     var hpaNumbers = ["76543210"];
  //     var branchCode = "CODE";
  //     // Arrange
  //     when(() => mockPaymentHistoryApi.fetchPaymentHistory(
  //         hpaNumber: hpaNumbers.join(","),
  //         agentBranchCode: branchCode)).thenAnswer((_) => throw Exception());
  //     // Act
  //     Result result =
  //         await repositoryImpl.fetchPaymentHistory(hpaNumbers, branchCode);
  //     // Expect
  //     expect((result is Fail<void>), true);
  //   } catch (e) {
  //     return;
  //   }
  // });
}
