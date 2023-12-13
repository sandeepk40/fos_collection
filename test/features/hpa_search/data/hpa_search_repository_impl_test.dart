import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart";
import "package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart";
import "package:fos_collection/features/hpa_search/data/repository_impl/hpa_search_repository_impl.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_entity.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_request_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockAllocatedAccountApi extends Mock implements AllocatedAccountApi {
  MockAllocatedAccountApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockAllocatedAccountApi mockAllocatedAccountApi;
  late HpaSearchRepositoryImpl hpaSearchRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockAllocatedAccountApi = MockAllocatedAccountApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        hpaSearchRepositoryImpl = HpaSearchRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            allocatedAccountApi: mockAllocatedAccountApi)
      });

  AllocatedAccountRespModel getSuccessResponseHpaSearch(String caseType,
      {String bdDate = "", String lastEmiDate = "", String dlDate = ""}) {
    var resModel1 = AllocatedAccountModel(
        loanAccountNumber: "",
        firstName: "",
        accountType: "FINONE",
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
            allocatedAccounts: [resModel1], totalCount: 10));
  }

  HpaSearchRequesttEntity getHpaSerachRequestEntity({String searchText = ""}) {
    HpaSearchRequesttEntity allocatedAccountsReqEntity =
        HpaSearchRequesttEntity();
    Map<String, String?> mapFilters = Map<String, String?>();
    mapFilters.putIfAbsent("CollectionStatus", () => "");
    mapFilters.putIfAbsent("Ageing", () => "");
    mapFilters.putIfAbsent("Rollrate", () => "");
    mapFilters.putIfAbsent("Actions", () => "");
    mapFilters.putIfAbsent("frequencyOfPayments", () => "");
    mapFilters.putIfAbsent("sortBy", () => "");
    mapFilters.putIfAbsent("RiskRating", () => "");
    allocatedAccountsReqEntity.pageSize = 10;
    allocatedAccountsReqEntity.pageNumber = 1;
    allocatedAccountsReqEntity.searchText = "";
    allocatedAccountsReqEntity.filterSortAttributes = mapFilters;
    return allocatedAccountsReqEntity;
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

  test("Search Allocated Account", () async {
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAllocatedAccountApi.fetchAllocatedAccounts(
            pageNumber: 1, pageSize: 10, searchText: ""))
        .thenAnswer((_) => Future.value(getSuccessResponseHpaSearch("BD")));

    Result<HpaSearchEntity> result = await hpaSearchRepositoryImpl
        .searchHpaNumberAccount(getHpaSerachRequestEntity());
    //Assert
    expect(result.status, Status.Success);
  });

  test("Search Allocated Account Failure Status", () async {
    var expectedResponse = AllocatedAccountRespModel(
        status: "failure",
        data: AllocatedAccountDataResp(allocatedAccounts: [], totalCount: 0));
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
        .thenAnswer((_) => Future.value(expectedResponse));
    final result = await hpaSearchRepositoryImpl.searchHpaNumberAccount(null);
    expect(result.status, Status.Failure);
  });
}
