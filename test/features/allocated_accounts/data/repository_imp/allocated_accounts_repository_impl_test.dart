import "package:dio/dio.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/datasource/local/allocated_accounts_db_datasource.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:network/repository/models/result.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../datasource/remote/local/allocated_accounts_db_datasource_test.dart";

class MockAllocatedAccountApi extends Mock implements AllocatedAccountApi {
  MockAllocatedAccountApi(MockDio mockDio);
}

class MockAllocatedAccountsDbDataSource extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockAllocatedAccountApi mockAllocatedAccountApi;
  late AllocatedAccountsRepositoryImpl allocatedAccountsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountsDbDataSource mockAllocatedAccountsDbDataSource;
  late MockDio mockDio;
  late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;

  setUp(() => {
        mockDio = MockDio(),
        mockAllocatedAccountApi = MockAllocatedAccountApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockAllocatedAccountsDbDataSource = MockAllocatedAccountsDbDataSource(),
        mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource(),
        allocatedAccountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource,
            dbSource: mockAllocatedAccountSyncDBSource,
            allocatedAccountApi: mockAllocatedAccountApi)
      });

  group("allocated Accounts", () {
    List<AllocatedAccountEntity> listAllocatedAccounts = [];
    AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
      accountName: "Balram",
      loanAccountNumber: "LOREM123456354",
      amount: "10000",
      dDate: "23 Sep 2023",
      caseType: CaseType.PD,
      ccReferred: true,
      openingDPD: "10",
      currentDPD: "20",
      riskRatingColor:
          CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
              .riskTypeColor,
      riskRatingText:
          CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
              .riskTypeText,
    );
    listAllocatedAccounts.add(allocatedAccountEntity);

    AllocatedAccountsReqEntity getAllocatedAccountRequestEntity(
        {String searchText = ""}) {
      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      Map<String, String?> mapFilters = Map<String, String?>();
      mapFilters.putIfAbsent("CollectionStatus".toLowerCase(), () => "");
      mapFilters.putIfAbsent("Ageing".toLowerCase(), () => "");
      mapFilters.putIfAbsent("Rollrate".toLowerCase(), () => "");
      mapFilters.putIfAbsent("Actions".toLowerCase(), () => "");
      mapFilters.putIfAbsent("frequencyOfPayments".toLowerCase(), () => "");
      mapFilters.putIfAbsent("sortBy".toLowerCase(), () => "");
      mapFilters.putIfAbsent("RiskRating".toLowerCase(), () => "");
      allocatedAccountsReqEntity.pageSize = 10;
      allocatedAccountsReqEntity.pageNumber = 1;
      allocatedAccountsReqEntity.searchText = searchText;
      allocatedAccountsReqEntity.filterSortAttributes = mapFilters;
      return allocatedAccountsReqEntity;
    }

    AllocatedAccountRespModel getSuccessResponseAccordingCaseType(
        String caseType,
        {String bdDate = "",
        String lastEmiDate = "",
        String dlDate = ""}) {
      var resModel1 = AllocatedAccountModel(
          loanAccountNumber: "",
          accountType: "",
          firstName: "",
          middleName: "",
          fatherName: "",
          lastName: "",
          accountStatus: caseType,
          overdueDemand: 0,
          currentDemand: 0,
          riskRating: "",
          openingDPD: "",
          currentDPD: "",
          isCCReferred: false,
          dueDate: "",
          badDebtDate: bdDate,
          lastEMIDate: lastEmiDate,
          dlDate: "",
          disposalLossAmount: 0,
          disposalLossDate: "");
      return AllocatedAccountRespModel(
          status: "success",
          data: AllocatedAccountDataResp(
              allocatedAccounts: [resModel1], totalCount: 100));
    }

    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });

    test("Allocated Account Success Response with DL Case", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
              pageNumber: 1,
              pageSize: 10,
              collectionStatus: "",
              ageing: "",
              rollRate: "",
              actions: "",
              frequencyOfPayments: "",
              sortBy: "",
              searchText: "",
              riskRating: "",
              sortOrder: null))
          .thenAnswer(
              (_) => Future.value(getSuccessResponseAccordingCaseType("DL")));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(getAllocatedAccountRequestEntity());
      //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Success Response with BD Case", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
              pageNumber: 1,
              pageSize: 10,
              collectionStatus: "",
              ageing: "",
              rollRate: "",
              actions: "",
              frequencyOfPayments: "",
              sortBy: "",
              searchText: "",
              riskRating: "",
              sortOrder: null))
          .thenAnswer(
              (_) => Future.value(getSuccessResponseAccordingCaseType("BD")));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(getAllocatedAccountRequestEntity());
      //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
              pageNumber: 1,
              pageSize: 10,
              collectionStatus: "",
              ageing: "",
              rollRate: "",
              actions: "",
              frequencyOfPayments: "",
              sortBy: "",
              searchText: "",
              riskRating: "",
              sortOrder: null))
          .thenAnswer(
              (_) => Future.value(getSuccessResponseAccordingCaseType("PD")));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(getAllocatedAccountRequestEntity());
      //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Search Success Response", () async {
      var resModel1 = AllocatedAccountModel(
          loanAccountNumber: "LOREM123456354",
          firstName: "",
          accountType: "",
          middleName: "",
          fatherName: "",
          lastName: "",
          accountStatus: "PD",
          overdueDemand: 0,
          currentDemand: 0,
          riskRating: "",
          openingDPD: "",
          currentDPD: "",
          isCCReferred: false,
          dueDate: "",
          badDebtDate: "",
          lastEMIDate: "",
          dlDate: "",
          disposalLossAmount: 0,
          disposalLossDate: "");
      var response = AllocatedAccountRespModel(
          status: "success",
          data: AllocatedAccountDataResp(
              allocatedAccounts: [resModel1], totalCount: 1));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
          searchText: "LOREM123456354",
          pageNumber: 1,
          pageSize: 10,
          collectionStatus: "",
          ageing: "",
          rollRate: "",
          actions: "",
          frequencyOfPayments: "",
          sortBy: "",
          riskRating: "",
          sortOrder: null)).thenAnswer((_) => Future.value(response));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl.fetchAllocatedAccounts(
              getAllocatedAccountRequestEntity(searchText: "LOREM123456354"));
      //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Failure Status", () async {
      var expectedResponse = AllocatedAccountRespModel(
          status: "failure",
          data: AllocatedAccountDataResp(allocatedAccounts: [], totalCount: 0));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result =
          await allocatedAccountsRepositoryImpl.fetchAllocatedAccounts(null);
      expect(result.status, Status.Failure);
    });

    test("Allocated Account Offline Success Response", () async {
      List<AllocatedAccountDB> list = [];
      AllocatedAccountDB allocatedAccountDB = AllocatedAccountDB(
          DateTime.now(), "",
          amount: 0, accountStatus: "PD");
      list.add(allocatedAccountDB);
      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAllocatedAccountsDbDataSource.fetchAccountListing(
          0, 10, null)).thenReturn(list);
      //Assert
      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(allocatedAccountsReqEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Success Response with filters", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
              pageNumber: 1,
              pageSize: 10,
              collectionStatus: "",
              ageing: "",
              rollRate: "",
              actions: "",
              frequencyOfPayments: "",
              sortBy: "",
              searchText: "",
              riskRating: "",
              sortOrder: null))
          .thenAnswer(
              (_) => Future.value(getSuccessResponseAccordingCaseType("PD")));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(getAllocatedAccountRequestEntity());
      //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Failure Response with filters", () async {
      var response = AllocatedAccountRespModel(
          status: "failure",
          data: AllocatedAccountDataResp(allocatedAccounts: [], totalCount: 0));
      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
          pageNumber: 1,
          pageSize: 10,
          collectionStatus: "",
          ageing: "",
          rollRate: "",
          actions: "",
          frequencyOfPayments: "",
          sortBy: "",
          searchText: "")).thenAnswer((_) => Future.value(response));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(getAllocatedAccountRequestEntity());
      //Assert
      expect(result.status, Status.Failure);
    });
  });
}
