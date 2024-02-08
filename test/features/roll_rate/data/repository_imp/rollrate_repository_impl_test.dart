import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/roll_rate/data/datasource/remote/roll_rate_api.dart";
import "package:fos_collection/features/roll_rate/data/model/roll_rate_response_model.dart";
import "package:fos_collection/features/roll_rate/data/repository_impl/roll_rate_repository_impl.dart";
import "package:fos_collection/features/roll_rate/domain/entities/roll_rate_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockRollRateApi extends Mock implements RollRateApi {
  MockRollRateApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockRollRateApi mockRollRateApi;
  late RollRateRepositoryImpl rollRateRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockRollRateApi = MockRollRateApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        rollRateRepositoryImpl = RollRateRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            rollRateApi: mockRollRateApi)
      });

  group("RollRate Result", () {
    RollRateResponseModel rollRateResponseModel = RollRateResponseModel(
        status: "success",
        data: RollRateDataModel(rollRateData: [
          RollRateData(
              parameter: "Rollback",
              noOfContracts: 10,
              ageing: "1",
              percentage: "40.23"),
          RollRateData(
              parameter: "Forward flow",
              noOfContracts: 2,
              ageing: "2",
              percentage: "20.12"),
          RollRateData(
              parameter: "Stabilized",
              noOfContracts: 10,
              ageing: "3",
              percentage: "40.23"),
          RollRateData(
              parameter: "Normal flow",
              noOfContracts: 10,
              ageing: "4",
              percentage: "80.23"),
        ]));

    test("RollRate list when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRollRateApi.getRollRateDetails())
          .thenAnswer((_) => Future.value(rollRateResponseModel));
      // act
      Result<Map<String, List<RollRateEntity>?>> result =
          await rollRateRepositoryImpl.fetchRollRateData();
      //Assert
      expect(result.status, Status.Success);
    });

    test("RollRate list when Network is not connected", () async {
      RollRateResponseModel rollRateResponseModel =
          RollRateResponseModel(status: "failure", data: null);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockRollRateApi.getRollRateDetails())
          .thenAnswer((_) => Future.value(rollRateResponseModel));
      // act
      Result<Map<String, List<RollRateEntity>?>> result =
          await rollRateRepositoryImpl.fetchRollRateData();
      //Assert
      expect(result.status, Status.Failure);
    });

    test("RollRate Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRollRateApi.getRollRateDetails())
          .thenAnswer((_) => Future.value(rollRateResponseModel));

      Result<Map<String, List<RollRateEntity>?>> result =
          await rollRateRepositoryImpl.fetchRollRateData();
      //Assert
      expect(result.status, Status.Success);
    });

    test("RollRate Failure Status", () async {
      var expectedResponse = RollRateResponseModel(
          status: "failure", data: RollRateDataModel(rollRateData: []));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRollRateApi.getRollRateDetails())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await rollRateRepositoryImpl.fetchRollRateData();
      expect(result.status, Status.Failure);
    });
    test("RollRate API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRollRateApi.getRollRateDetails())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<Map<String, List<RollRateEntity>?>> result =
          await rollRateRepositoryImpl.fetchRollRateData();
      // Expect
      expect((result as Fail<Map<String, List<RollRateEntity>?>>).errorMessage,
          "Exception: Api Error");
    });
  });
}
