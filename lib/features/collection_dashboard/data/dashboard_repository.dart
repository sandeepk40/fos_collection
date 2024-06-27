import "package:database/collection/landing_page/landing_page_db_source_impl.dart";
import "package:database/collection/landing_page/tables/landing_page_data.dart";
import "package:collection/collection.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:realm/realm.dart";
import "../../../core/constants/app_constants.dart";
import "../../../core/constants/app_strings.dart";
import "../../../core/extensions/enum_extensions.dart";
import "../../../core/utils/collection_dashboard_data_sync_info.dart";
import "../../../network/network_service.dart";
import "../../common/collection_summary/domain/sync_status.dart";
import "../../common/master_config.dart";
import "../../common/user/domain/entities/user_info_entity.dart";
import "../domain/entities/collection_summary/collection_summary_activity_type.dart";
import "../domain/entities/collection_summary/collection_summary_entity.dart";
import "../domain/entities/collection_summary/collection_summary_metrics_type.dart";
import "../domain/entities/collection_summary/collection_summary_type.dart";
import "../domain/entities/home_screen_entity.dart";
import "../domain/entities/my_task/my_task_entity.dart";
import "../domain/entities/my_task/my_task_type.dart";
import "../domain/entities/performance/performance_metric_entity.dart";
import "../domain/mapper/mapper_home_screen_entity.dart";
import "../domain/repository/dashboard_repository.dart";
import "datasource/remote/landing_page_api.dart";
import "models/remote/landing_page_response_model.dart";

class DashboardRepositoryImpl extends DashboardRepository {
  late final LandingPageApi _landingPageApi;
  late final MapperHomeScreenEntity _mapperHomeScreenEntity;
  final NetworkConnectivityInfo networkInfo;
  late LandingPageDataDBSource _landingPageDataDBSource;

  DashboardRepositoryImpl(
      {required this.networkInfo,
      LandingPageApi? landingPageApi,
      MapperHomeScreenEntity? mapperHomeScreenEntity,
      LandingPageDataDBSource? landingPageDataDBSource}) {
    _landingPageApi = landingPageApi ??
        LandingPageApi(
          CollectionNetworkClient().dio,
        );
    _mapperHomeScreenEntity =
        mapperHomeScreenEntity ?? MapperHomeScreenEntity();
    _landingPageDataDBSource = landingPageDataDBSource ??
        LandingPageDataDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<HomeScreenEntity>> fetchDashboardDetails({
    required UserType userType,
    required String empId,
    required UserAccessType userAccessType,
    required bool isSuperVisor,
  }) async {
    if (await networkInfo.isInternetAvailable() == false) {
      LandingPageData? landingPageData =
          _landingPageDataDBSource.getLandingPageData(empId);
      if (landingPageData != null) {
        final homeScreenEntity =
            _getDataFromLandingPageDB(landingPageData, isSuperVisor);
        return Result.success(homeScreenEntity);
      }
      return Result.success(HomeScreenEntity(
        myCollectionSummary: [],
        myTasksList: [],
        performanceMetricList: [],
        xoxodayIncentive: "",
        xoxodayUrl: "",
        isSuperVisor: isSuperVisor,
        syncStatus: SyncStatus.failed,
      ));
    }
    try {
      LandingPageResponseModel response = await _landingPageApi
          .fetchLandingPageDetails(isSupervisor: isSuperVisor);
      SyncStatus syncStatus = enumFromString(SyncStatus.values,
          response.data?.dataStatus ?? "", SyncStatus.failed);
      CollectionDashboardDataSyncInfo().syncStatus = syncStatus;
      DateTime? lastSynced = response.data?.lastSynced;

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            final homeScreenEntity = _mapperHomeScreenEntity.transform(
                collectionDashboard: response.data!,
                userType: userType,
                userAccessType: userAccessType,
                isSupervisor: isSuperVisor,
                screenType: ScreenType.landing,
                syncStatus: syncStatus,
                lastSynced: lastSynced);
            final dashboardDBData =
                _mappingDataIntoLandingPageDB(homeScreenEntity, empId);
            final dashBoardOfflineData = await _landingPageDataDBSource
                .storeLandingPageData(dashboardDBData);
            if (!dashBoardOfflineData) {
              return Result.apiFailure(kDashBoardStorageFailure);
            }
            return Result.success(homeScreenEntity);
          } else {
            return Result.apiFailure(HomeScreenEntity(
              myCollectionSummary: [],
              myTasksList: [],
              performanceMetricList: [],
              xoxodayIncentive: "",
              xoxodayUrl: "",
              isSuperVisor: isSuperVisor,
              syncStatus: SyncStatus.failed,
            ));
          }
        case APIStatus.failure:
          return Result.success(HomeScreenEntity(
            myCollectionSummary: [],
            myTasksList: [],
            performanceMetricList: [],
            xoxodayIncentive: "",
            xoxodayUrl: "",
            isSuperVisor: isSuperVisor,
            syncStatus: SyncStatus.failed,
          ));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  LandingPageData _mappingDataIntoLandingPageDB(
      HomeScreenEntity homeScreenEntity, String empId) {
    List<LandingPageCommonMetricDB> performanceList = [];
    List<LandingPageCommonMetricDB> myTasksList = [];
    List<LandingPageCollectionSummaryDB> myCollectionSummaryList = [];

    performanceList = homeScreenEntity.performanceMetricList.map((e) {
      return LandingPageCommonMetricDB(ObjectId(),
          value: e.value,
          type: e.type,
          formatType: e.format.name,
          title: e.title);
    }).toList();

    myTasksList = homeScreenEntity.myTasksList.map((e) {
      return LandingPageCommonMetricDB(
        ObjectId(),
        value: e.value,
        type: e.type,
        formatType: e.format.name,
        title: e.title,
      );
    }).toList();

    myCollectionSummaryList =
        homeScreenEntity.myCollectionSummary.map((collectionSummaryList) {
      return LandingPageCollectionSummaryDB(
        ObjectId(),
        type: collectionSummaryList.type.name,
        collectionSummaryMetricsDBList: collectionSummaryList
            .collectionSummaryMetrics
            .map((collectionSummaryMetricsList) {
          return LandingPageCommonMetricDB(
            ObjectId(),
            value: collectionSummaryMetricsList.value,
            type: collectionSummaryMetricsList.type.name,
            formatType: collectionSummaryMetricsList.unit,
          );
        }).toList(),
        activityDetailsDBList:
            collectionSummaryList.activityDetails.map((activityDetailsList) {
          return LandingPageActivityDetailsDB(
            ObjectId(),
            value: activityDetailsList.value,
            type: activityDetailsList.type.name,
            unit: activityDetailsList.unit,
          );
        }).toList(),
      );
    }).toList();

    return LandingPageData(empId,
        xoxodayIncentive: homeScreenEntity.xoxodayIncentive ?? "",
        xoxodayUrl: homeScreenEntity.xoxodayUrl ?? "",
        performanceMetricDBList: performanceList,
        myTasksDBList: myTasksList,
        myCollectionSummaryDBList: myCollectionSummaryList,
        syncStatus: homeScreenEntity.syncStatus.name,
        lastSynced: homeScreenEntity.lastSynced?.millisecondsSinceEpoch);
  }

  HomeScreenEntity _getDataFromLandingPageDB(
      LandingPageData landingPageData, bool isSupervisor) {
    List<PerformanceMetricEntity> performanceMetricList = [];
    List<MyTaskEntity> myTasksList = [];
    List<CollectionSummaryEntity> myCollectionSummary = [];

    performanceMetricList = landingPageData.performanceMetricDBList.map((e) {
      return PerformanceMetricEntity(
        value: e.value ?? 0.0,
        format: enumFromString(DashboardItemFormat.values, e.formatType ?? "",
            DashboardItemFormat.none),
        type: e.type ?? "",
        title: e.title ?? "",
      );
    }).toList();

    myTasksList = landingPageData.myTasksDBList.map((e) {
      return MyTaskEntity(
        value: e.value ?? 0.0,
        format: enumFromString(DashboardItemFormat.values, e.formatType ?? "",
            DashboardItemFormat.none),
        taskType: MyTaskType.values
                .firstWhereOrNull((element) => element.name == e.type) ??
            MyTaskType.undefined,
        type: e.type ?? "",
        title: e.title ?? "",
      );
    }).toList();

    myCollectionSummary = landingPageData.myCollectionSummaryDBList
        .map((collectionSummaryDBList) {
      return CollectionSummaryEntity(
        type: CollectionSummaryType.values.firstWhereOrNull(
                (element) => element.name == collectionSummaryDBList.type) ??
            CollectionSummaryType.undefined,
        collectionSummaryMetrics: collectionSummaryDBList
            .collectionSummaryMetricsDBList
            .map((collectionSummaryMetricsDBList) {
          return CollectionSummaryMetricsEntity(
            value: collectionSummaryMetricsDBList.value ?? 0.0,
            unit: collectionSummaryMetricsDBList.formatType,
            type: CollectionSummaryMetricsType.values.firstWhereOrNull(
                    (element) =>
                        element.name == collectionSummaryMetricsDBList.type) ??
                CollectionSummaryMetricsType.undefined,
          );
        }).toList(),
        activityDetails: collectionSummaryDBList.activityDetailsDBList
            .map((activityDetailsDBList) {
          return CollectionSummaryActivityEntity(
              value: activityDetailsDBList.value ?? "0",
              unit: activityDetailsDBList.unit,
              type: CollectionSummaryActivityType.values.firstWhereOrNull(
                      (element) =>
                          element.name == activityDetailsDBList.type) ??
                  CollectionSummaryActivityType.undefined);
        }).toList(),
      );
    }).toList();

    return HomeScreenEntity(
        xoxodayIncentive: landingPageData.xoxodayIncentive,
        xoxodayUrl: landingPageData.xoxodayUrl,
        performanceMetricList: performanceMetricList,
        myTasksList: myTasksList,
        myCollectionSummary: myCollectionSummary,
        isSuperVisor: isSupervisor,
        lastSynced: landingPageData.lastSynced != null
            ? DateTime.fromMillisecondsSinceEpoch(landingPageData.lastSynced!)
            : null,
        syncStatus: enumFromString(SyncStatus.values,
            landingPageData.syncStatus ?? "", SyncStatus.none));
  }
}
