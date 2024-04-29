import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/my_teams/data/datasource/remote/my_teams_details_api.dart";
import "package:fos_collection/features/my_teams/data/model/my_teams_details_response_model.dart";
import "package:fos_collection/features/my_teams/data/repository_imp/my_teams_repository_impl.dart";
import "package:fos_collection/features/my_teams/domain/entities/my_teams_data.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../mock_data_my_teams.dart";

class MockMyTeamsDetailsApi extends Mock implements MyTeamsDetailsApi {
  MockMyTeamsDetailsApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockMyTeamsDetailsApi mockApi;
  late MyTeamsRepositoryImpl repository;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockApi = MockMyTeamsDetailsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        repository = MyTeamsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo, apiProvider: mockApi)
      });

  group("My Teams Result", () {
    MyTeamsDetailsResponseModel responseModel =
        MyTeamsDetailsResponseModel.fromJson(myTeamsMockSuccessResponse);

    test("My Teams Api when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.getMyTeamsDetails())
          .thenAnswer((_) => Future.value(responseModel));
      // act
      Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
          "100005843",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.abmOrACM);
      //Assert
      expect(result.status, Status.Success);
    });

    test("My Teams Api when Network is not connected", () async {
      responseModel.status = "failure";
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockApi.getMyTeamsDetails())
          .thenAnswer((_) => Future.value(responseModel));
      // act
      Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
          "100005843",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.abmOrACM);
      //Assert
      expect(result.status, Status.Failure);
    });

    test("My Teams Api Success Response", () async {
      responseModel.status = "success";
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.getMyTeamsDetails())
          .thenAnswer((_) => Future.value(responseModel));

      Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
          "100005843",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.abmOrACM);
      //Assert
      expect(result.status, Status.Success);
    });

    test("My Teams Failure Status", () async {
      responseModel.status = "failure";
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.getMyTeamsDetails())
          .thenAnswer((_) => Future.value(responseModel));
      Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
          "100005843",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.abmOrACM);
      expect(result.status, Status.Failure);
    });
    test("My Teams API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockApi.getMyTeamsDetails())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<MyTeamsData?> result = await repository.getMyTeamsDetails(
          "100005843",
          UserType.blm,
          UserRole.businessAndCollections,
          UserAccessType.abmOrACM);
      // Expect
      expect(
          (result as Fail<MyTeamsData?>).errorMessage, "Exception: Api Error");
    });
  });

  test("filterByMasterConfig returns correct TeamsMetricsData", () {
    final totalContracts = 100;
    final type = CollectionSummaryType.ftd;
    final dataItems = [
      {"reporteeName": "John Doe", "sapCode": "12345", "contractCount": 50},
      {"reporteeName": "Jane Smith", "sapCode": "67890", "contractCount": 30},
    ];
    final masterConfiguration = [
      DashboardDataValueEntity(
          key: "key1", value: "10", format: DashboardItemFormat.amount),
      DashboardDataValueEntity(
          key: "key2", value: "20", format: DashboardItemFormat.percentage),
    ];

    final result = repository.filterByMasterConfig(
        totalContracts: totalContracts,
        type: type,
        dataItems: dataItems,
        masterConfiguration: masterConfiguration);

    // Add assertions to verify the correctness of the returned TeamsMetricsData
    expect(result.headerRows, equals(masterConfiguration));
    expect(result.totalCount, equals(totalContracts));
    expect(result.dataEntries.length, equals(dataItems.length));
    // Add more assertions based on the expected behavior of the method
  });
}
