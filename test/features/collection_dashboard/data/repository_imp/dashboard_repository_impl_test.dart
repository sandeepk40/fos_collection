import "package:database/collection/landing_page/landing_page_db_source_impl.dart";
import "package:database/collection/landing_page/tables/landing_page_data.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/collection_dashboard/data/dashboard_repository.dart";
import "package:fos_collection/features/collection_dashboard/data/datasource/remote/landing_page_api.dart";
import "package:fos_collection/features/collection_dashboard/data/models/remote/landing_page_response_model.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_activity_type.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_metrics_type.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/home_screen_entity.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/my_task/my_task_type.dart";
import "package:fos_collection/features/collection_dashboard/domain/mapper/mapper_home_screen_entity.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";

class MockLandingPageApi extends Mock implements LandingPageApi {
  MockLandingPageApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockLandingPageDataDBSource extends Mock
    implements LandingPageDataDBSource {
  MockLandingPageDataDBSource(int databaseSchemaVersion);
}

class FakeLandingPageDataDB extends Fake implements LandingPageData {}

void main() {
  late MockLandingPageApi mockLandingPageApi;
  late DashboardRepositoryImpl dashboardRepositoryImpl;
  late MapperHomeScreenEntity mapperHomeScreenEntity;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockLandingPageDataDBSource mockLandingPageDataDBSource;

  setUp(() => {
        mockDio = MockDio(),
        registerFallbackValue(FakeLandingPageDataDB()),
        mockLandingPageApi = MockLandingPageApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mapperHomeScreenEntity = MapperHomeScreenEntity(),
        mockLandingPageDataDBSource =
            MockLandingPageDataDBSource(databaseSchemaVersion),
        dashboardRepositoryImpl = DashboardRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            landingPageApi: mockLandingPageApi,
            mapperHomeScreenEntity: mapperHomeScreenEntity,
            landingPageDataDBSource: mockLandingPageDataDBSource)
      });

  group("Dashboard Result", () {
    String empId = "24004088";
    LandingPageResponseModel landingPageResponseModel =
        LandingPageResponseModel(
            status: "success",
            data: CollectionDashboard(
                incentiveThisMonth: IncentiveThisMonth(
                    xoxodayUrl: "https://www.google.com/",
                    xoxodayIncentive: 10000.0),
                performance: {
                  "collectionEfficiency": 35.0,
                  "cdEfficiency": 22,
                  "forwardFlowCases": 67.0,
                  "is30Plus6MOB": 3.0,
                  "ageing1FFPercnet": 23.0,
                  "pnpaCount": 2,
                  "nilOdPercent": 22.0,
                  "cdDueCount": 22,
                  "ageing0PerfPercent": 38.0,
                  "earlyDelinquency": 45.0,
                  "ageing2FF": 2,
                  "ageing3FF": 3,
                  "npaResolution": 23.0,
                  "collected": 20000.0
                },
                myTasks: {
                  "casesToday": 0,
                  "cashTobeDepositied": 0.0,
                  "ffContracts": 7.0,
                  "is30Plus6MOBContracts": 3.0,
                  "lastPlusCurrentMonthUnpaid": 334.0,
                  "ageing1FF": 1,
                  "ageing3FF": 3,
                  "stage3Contracts": 34.0,
                  "is3PlusBrokenPTP": 3.0,
                  "ageing2FF": 2,
                  "unpaidCCcases": 12,
                  "ageing4to12FF": 5
                },
                collectionSummary: CollectionSummary(
                    totalCollectionMtd: 3.0,
                    cashDDChkCollectionMtd: 33.0,
                    digitalCollectionMtd: 21.0,
                    totalCollectionFtd: 0.0,
                    cashDDChkCollectionFtd: 0.0,
                    digitalCollectionFtd: 0.0,
                    activityDetails: ActivityDetails(
                        customerContactedMtd: 45.0,
                        customerVisitedMtd: 2.0,
                        receiptsIssuedMtd: 23.0,
                        ptpCountMtd: 2.0,
                        ptpDuevsBrokenMtd: "10/20",
                        customerContactedFtd: 0.0,
                        customerVisitedFtd: 0.0,
                        receiptsIssuedFtd: 0.0,
                        ptpCountFtd: 0.0,
                        ptpDuevsBrokenFtd: "10/20"))));

    LandingPageData landingPageData = LandingPageData(empId,
        xoxodayUrl: "https://www.google.com/",
        xoxodayIncentive: "₹10,000",
        performanceMetricDBList: [
          LandingPageCommonMetricDB(ObjectId(),
              value: 35.0, type: "collectionEfficiency", formatType: "percent"),
          LandingPageCommonMetricDB(ObjectId(),
              value: 22, type: "cdEfficiency", formatType: "percent"),
        ],
        myTasksDBList: [
          LandingPageCommonMetricDB(ObjectId(),
              value: 0, type: MyTaskType.casesToday.name, formatType: ""),
          LandingPageCommonMetricDB(ObjectId(),
              value: 0,
              type: MyTaskType.cashTobeDepositied.name,
              formatType: "₹"),
        ],
        myCollectionSummaryDBList: [
          LandingPageCollectionSummaryDB(ObjectId(),
              type: CollectionSummaryType.ftd.name,
              collectionSummaryMetricsDBList: [
                LandingPageCommonMetricDB(ObjectId(),
                    value: 0.0,
                    type: CollectionSummaryMetricsType.totalCollection.name,
                    formatType: "amount"),
                LandingPageCommonMetricDB(ObjectId(),
                    value: 0.0,
                    type: CollectionSummaryMetricsType.cashDDChkCollection.name,
                    formatType: "amount"),
                LandingPageCommonMetricDB(ObjectId(),
                    value: 0.0,
                    type: CollectionSummaryMetricsType.digitalCollection.name,
                    formatType: "amount")
              ],
              activityDetailsDBList: [
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "0",
                    type: CollectionSummaryActivityType.customerContacted.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "0",
                    type: CollectionSummaryActivityType.customerVisited.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "0",
                    type: CollectionSummaryActivityType.receiptsIssued.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "0",
                    type: CollectionSummaryActivityType.ptpCount.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "10/20",
                    type: CollectionSummaryActivityType.ptpDuevsBroken.name,
                    unit: ""),
              ]),
          LandingPageCollectionSummaryDB(ObjectId(),
              type: CollectionSummaryType.mtd.name,
              collectionSummaryMetricsDBList: [
                LandingPageCommonMetricDB(ObjectId(),
                    value: 3.0,
                    type: CollectionSummaryMetricsType.totalCollection.name,
                    formatType: "₹"),
                LandingPageCommonMetricDB(ObjectId(),
                    value: 33.0,
                    type: CollectionSummaryMetricsType.cashDDChkCollection.name,
                    formatType: "₹"),
                LandingPageCommonMetricDB(ObjectId(),
                    value: 21.0,
                    type: CollectionSummaryMetricsType.digitalCollection.name,
                    formatType: "₹")
              ],
              activityDetailsDBList: [
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "45",
                    type: CollectionSummaryActivityType.customerContacted.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "2",
                    type: CollectionSummaryActivityType.customerVisited.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "23",
                    type: CollectionSummaryActivityType.receiptsIssued.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "2",
                    type: CollectionSummaryActivityType.ptpCount.name,
                    unit: ""),
                LandingPageActivityDetailsDB(ObjectId(),
                    value: "10/20",
                    type: CollectionSummaryActivityType.ptpDuevsBroken.name,
                    unit: ""),
              ]),
        ]);

    ///UserType BLM
    test("LandingPage API BLM User Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(landingPageResponseModel));
      when(() => mockLandingPageDataDBSource.storeLandingPageData(any()))
          .thenAnswer((_) => Future.value(true));
      // act
      Result<HomeScreenEntity> result =
          await dashboardRepositoryImpl.fetchDashboardDetails(
              userType: UserType.blm,
              empId: empId,
              userAccessType: UserAccessType.fieldExecutive,
              isSuperVisor: false);
      //Assert
      expect(result.status, Status.Success);
    });

    ///UserType BAU
    test("LandingPage API BAU User Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(landingPageResponseModel));
      when(() => mockLandingPageDataDBSource.storeLandingPageData(any()))
          .thenAnswer((_) => Future.value(true));
      // act
      Result<HomeScreenEntity> result =
          await dashboardRepositoryImpl.fetchDashboardDetails(
              userType: UserType.bau,
              empId: empId,
              userAccessType: UserAccessType.fieldExecutive,
              isSuperVisor: false);
      //Assert
      expect(result.status, Status.Success);
    });

    ///UserType BSO
    test("LandingPage API BSO User Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(landingPageResponseModel));
      when(() => mockLandingPageDataDBSource.storeLandingPageData(any()))
          .thenAnswer((_) => Future.value(true));
      // act
      Result<HomeScreenEntity> result =
          await dashboardRepositoryImpl.fetchDashboardDetails(
              userType: UserType.bso,
              empId: empId,
              userAccessType: UserAccessType.fieldExecutive,
              isSuperVisor: false);
      //Assert
      expect(result.status, Status.Success);
    });

    ///UserType BFE
    test("LandingPage API BFE User Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(landingPageResponseModel));
      when(() => mockLandingPageDataDBSource.storeLandingPageData(any()))
          .thenAnswer((_) => Future.value(true));
      // act
      Result<HomeScreenEntity> result =
          await dashboardRepositoryImpl.fetchDashboardDetails(
              userType: UserType.bfe,
              empId: empId,
              userAccessType: UserAccessType.fieldExecutive,
              isSuperVisor: false);
      //Assert
      expect(result.status, Status.Success);
    });

    ///UserType BRE
    test("LandingPage API BRE User Success Response", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(landingPageResponseModel));
      when(() => mockLandingPageDataDBSource.storeLandingPageData(any()))
          .thenAnswer((_) => Future.value(true));
      // act
      Result<HomeScreenEntity> result =
          await dashboardRepositoryImpl.fetchDashboardDetails(
              userType: UserType.bre,
              empId: empId,
              userAccessType: UserAccessType.fieldExecutive,
              isSuperVisor: false);
      //Assert
      expect(result.status, Status.Success);
    });

    test("LandingPage API With no data ", () async {
      var expectedResponse = LandingPageResponseModel(status: "success");
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await dashboardRepositoryImpl.fetchDashboardDetails(
          userType: UserType.blm,
          empId: empId,
          userAccessType: UserAccessType.fieldExecutive,
          isSuperVisor: false);
      expect(result.status, Status.Failure);
    });
    test("LandingPage API when Network is not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(false));
      when(() => mockLandingPageDataDBSource.getLandingPageData(empId))
          .thenAnswer((_) => landingPageData);
      // act
      Result<HomeScreenEntity> result =
          await dashboardRepositoryImpl.fetchDashboardDetails(
              userType: UserType.blm,
              empId: empId,
              userAccessType: UserAccessType.fieldExecutive,
              isSuperVisor: false);
      //Assert
      expect(result.status, Status.Success);
    });

    test("LandingPage API Failure Status", () async {
      var expectedResponse = LandingPageResponseModel(
          status: "failure", data: CollectionDashboard());
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => Future.value(expectedResponse));
      final result = await dashboardRepositoryImpl.fetchDashboardDetails(
          userType: UserType.blm,
          empId: empId,
          userAccessType: UserAccessType.fieldExecutive,
          isSuperVisor: false);
      expect(result.status, Status.Success);
    });
    test("LandingPage API failure, failure => Api Error", () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() =>
              mockLandingPageApi.fetchLandingPageDetails(isSupervisor: false))
          .thenAnswer((_) => throw Exception("Api Error"));

      // Act
      final result = await dashboardRepositoryImpl.fetchDashboardDetails(
          userType: UserType.blm,
          empId: empId,
          userAccessType: UserAccessType.fieldExecutive,
          isSuperVisor: false);
      // Expect
      expect((result as Fail<HomeScreenEntity>).errorMessage,
          "Exception: Api Error");
    });
  });
}
