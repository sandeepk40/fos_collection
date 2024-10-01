import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/mapper/mapper_performance_metric_entity.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/performance/data/datasource/remote/performance_details_api.dart";
import "package:fos_collection/features/performance/data/model/performance_details_response_model.dart";
import "package:fos_collection/features/performance/data/repository_imp/performance_details_repository_impl.dart";
import "package:fos_collection/features/performance/domain/entities/performance_table_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockPerformanceDetailsApi extends Mock implements PerformanceDetailsApi {
  MockPerformanceDetailsApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockPerformanceDetailsApi mockPerformanceDetailsApi;
  late PerformanceDetailsRepositoryImpl performanceDetailsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  // late MapperHomeScreenEntity mapperHomeScreenEntity;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockPerformanceDetailsApi = MockPerformanceDetailsApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        performanceDetailsRepositoryImpl = PerformanceDetailsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            performanceDetailsApi: mockPerformanceDetailsApi,
            performanceMetricEntity: MapperPerformanceMetricEntity())
      });

  group("Performance Details Result", () {
    PerformanceDetailsResponseModel performanceDetailsResponseModel =
        PerformanceDetailsResponseModel(
            status: "success",
            data: PerformanceData(
                totalContactCount: 12,
                reporteesPerformanceList: [
                  {
                    "sapCode": "100005631",
                    "reporteeName": "Sunil K.",
                    "contractCount": 2,
                    "collectionEfficiencyPercent": 23,
                    "cdEfficiencyPercent": 25,
                    "fwdFlowPercent": 67,
                    "is30Plus6Mob": 7,
                    "pnpaCount": 2,
                    "nilOdPercent": 22,
                    "earlyDeliqPercent": 45,
                    "cdDueCount": 22,
                    "ageing0PerfPercent": 38,
                    "npaResolutionPercent": 23,
                    "bdBook": 2,
                    "amountCollected": 20000,
                    "incentive": 1000,
                    "ageing1FFPercent": 23,
                    "ageing2FFPercent": 33,
                    "ageing3FFPercent": 52
                  },
                  {
                    "sapCode": "100005595",
                    "reporteeName": "Dineshbabu N.",
                    "contractCount": 3,
                    "collectionEfficiencyPercent": 29,
                    "cdEfficiencyPercent": 21,
                    "fwdFlowPercent": 82,
                    "is30Plus6Mob": 5,
                    "pnpaCount": 1,
                    "nilOdPercent": 29,
                    "earlyDeliqPercent": 54,
                    "cdDueCount": 17,
                    "ageing0PerfPercent": 23,
                    "npaResolutionPercent": 34,
                    "bdBook": 6,
                    "amountCollected": 40000,
                    "incentive": 8000,
                    "ageing1FFPercent": 39,
                    "ageing2FFPercent": 41,
                    "ageing3FFPercent": 37
                  }
                ]));

    test("Performance Details list when Network is connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPerformanceDetailsApi.getReporteesPerformanceDetails())
          .thenAnswer((_) => Future.value(performanceDetailsResponseModel));
      // act
      Result<PerformanceTableEntity?> result =
          await performanceDetailsRepositoryImpl.getReporteesPerformanceDetails(
              "100005595",
              UserType.blm,
              UserRole.businessAndCollections,
              UserAccessType.abmOrACM);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Performance Details Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPerformanceDetailsApi.getReporteesPerformanceDetails())
          .thenAnswer((_) => Future.value(performanceDetailsResponseModel));
      Result<PerformanceTableEntity?> result =
          await performanceDetailsRepositoryImpl.getReporteesPerformanceDetails(
              "100005595",
              UserType.blm,
              UserRole.businessAndCollections,
              UserAccessType.abmOrACM);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Performance Details Failure Status", () async {
      var expectedResponse = PerformanceDetailsResponseModel(
          status: "failure",
          data: PerformanceData(reporteesPerformanceList: []));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPerformanceDetailsApi.getReporteesPerformanceDetails())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result =
          await performanceDetailsRepositoryImpl.getReporteesPerformanceDetails(
              "10005595",
              UserType.blm,
              UserRole.businessAndCollections,
              UserAccessType.abmOrACM);
      expect(result.status, Status.Failure);
    });

    test("RollRate API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockPerformanceDetailsApi.getReporteesPerformanceDetails())
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      Result<PerformanceTableEntity?> result =
          await performanceDetailsRepositoryImpl.getReporteesPerformanceDetails(
              "1005595",
              UserType.blm,
              UserRole.collections,
              UserAccessType.fieldExecutive);
      // Expect
      expect((result as Fail<PerformanceTableEntity?>).errorMessage,
          "Exception: Api Error");
    });
  });
}
