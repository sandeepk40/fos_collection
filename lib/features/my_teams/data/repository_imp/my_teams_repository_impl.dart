import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_activity_type.dart";
import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_metrics_type.dart";
import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "../../../common/collection_summary/domain/sync_status.dart";
import "../../../common/master_config.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../my_calendar/domain/entities/reportee_entity.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";
import "../../domain/entities/my_teams_data.dart";
import "../../domain/repositories/my_teams_repository.dart";
import "../datasource/remote/my_teams_details_api.dart";
import "../model/my_teams_details_response_model.dart";

class MyTeamsRepositoryImpl extends MyTeamsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final MyTeamsDetailsApi apiProvider;

  MyTeamsRepositoryImpl({
    required this.networkInfo,
    MyTeamsDetailsApi? apiProvider,
  }) {
    this.apiProvider =
        apiProvider ?? MyTeamsDetailsApi(
           CollectionNetworkClient().dio,
           // DioHelper.getDioClientMockoon(),
        );
  }

  @override
  Future<Result<MyTeamsData?>> getMyTeamsDetails(
      String userId,
      UserType userType,
      UserRole userRole,
      UserAccessType userAccessType) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      MyTeamsDetailsResponseModel responseModel =
          await apiProvider.getMyTeamsDetails();

      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          SyncStatus syncStatus = enumFromString(SyncStatus.values,
              responseModel.data?.dataStatus ?? "", SyncStatus.failed);
          DateTime? lastSynced = responseModel.data?.lastSynced;
          final myTeamsActivities =
              <CollectionSummaryType, CollectionMetricItemResponse?>{};
          if (responseModel.data?.ftd != null) {
            myTeamsActivities.addEntries(
                [MapEntry(CollectionSummaryType.ftd, responseModel.data?.ftd)]);
          }
          if (responseModel.data?.mtd != null) {
            myTeamsActivities.addEntries(
                [MapEntry(CollectionSummaryType.mtd, responseModel.data?.mtd)]);
          }
          final myTeamsData = myTeamsActivities.map((key, value) {
            return MapEntry(
                key,
                TeamsSummaryData(
                  type: key,
                  collections: filterByMasterConfig(
                      totalContracts:
                          value?.collectionSummary.totalContactCount ?? 0,
                      type: key,
                      dataItems: value?.collectionSummary.items ?? [],
                      masterConfiguration: CollectionSummaryMetricsType.values
                          .where((value) =>
                              value != CollectionSummaryMetricsType.undefined)
                          .map(
                            (e) => DashboardDataValueEntity(
                                key: e.name,
                                value: e.name,
                                format: DashboardItemFormat.amount),
                          )
                          .toList()),
                  activities: filterByMasterConfig(
                      totalContracts:
                          value?.activityDetails.totalContactCount ?? 0,
                      type: key,
                      dataItems: value?.activityDetails.items ?? [],
                      masterConfiguration: CollectionSummaryActivityType.values
                          .where((value) =>
                              value != CollectionSummaryActivityType.undefined)
                          .map((e) {
                        var formatType = DashboardItemFormat.none;
                        switch (e) {
                          case CollectionSummaryActivityType.customerContacted:
                          case CollectionSummaryActivityType.customerVisited:
                          case CollectionSummaryActivityType.receiptsIssued:
                          case CollectionSummaryActivityType.ptpCount:

                          case CollectionSummaryActivityType.threePlusBrokenPtp:
                          case CollectionSummaryActivityType.customersCannotPay:
                          case CollectionSummaryActivityType
                              .customersWillNotPay:
                          case CollectionSummaryActivityType
                              .customersNonContactable:
                          case CollectionSummaryActivityType.undefined:
                            formatType = DashboardItemFormat.none;
                            break;
                          case CollectionSummaryActivityType.ptpDuevsBroken:
                            formatType = DashboardItemFormat.outOf;
                            break;
                          case CollectionSummaryActivityType.employeesLoggedIn:
                            formatType = DashboardItemFormat.checkBox;
                            break;
                          case CollectionSummaryActivityType.distance:
                            formatType = DashboardItemFormat.distance;
                            break;
                        }
                        return DashboardDataValueEntity(
                            key: e.name, value: e.name, format: formatType);
                      }).toList()),
                ));
          });

          return Result.success(
            MyTeamsData(
              lastSynced: lastSynced,
              syncStatus: syncStatus,
              myTeamsData: myTeamsData.entries.map((e) => e.value).toList(),
            ),
          );

        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  TeamsMetricsData<CollectionsMetricEntity> filterByMasterConfig(
      {required int totalContracts,
      required CollectionSummaryType type,
      required List<Map<String, dynamic>> dataItems,
      required List<DashboardDataValueEntity> masterConfiguration}) {
    final items = dataItems ?? [];

    final reporteesData = items.map((reporteeInfo) {
      final reporteeEntity = ReporteeEntity(
        name: reporteeInfo["reporteeName"],
        sapCode: reporteeInfo["sapCode"],
        contractCount: reporteeInfo["contractCount"],
      );
      final metricsList = transform(items: reporteeInfo);
      return MapEntry(reporteeEntity, metricsList);
    }).toList();

    final reporteesMetricsData =
        Map<ReporteeEntity, List<CollectionsMetricEntity>>.fromEntries(
            reporteesData);

    final teamsMetricsData = TeamsMetricsData<CollectionsMetricEntity>(
      headerRows: masterConfiguration,
      totalCount: totalContracts,
      dataEntries: reporteesMetricsData.map((key, values) {
        final result = values
            .where((metricItem) => masterConfiguration
                .any((element) => element.key == metricItem.type))
            .toList();
        return MapEntry(key, matchToConfigData(result, masterConfiguration));
      }),
    );

    return teamsMetricsData;
  }

  List<CollectionsMetricEntity> matchToConfigData(
      List<CollectionsMetricEntity> result,
      List<DashboardDataValueEntity> masterConfigValues) {
    for (var item in result) {
      var configValue = masterConfigValues
          .cast<DashboardDataValueEntity?>()
          .firstWhere((element) => element?.key == item.type,
              orElse: () => null);
      if (configValue != null) {
        var index = masterConfigValues
            .cast<DashboardDataValueEntity?>()
            .indexOf(configValue);
        item.title = configValue.value;
        item.format = configValue.format;
        item.order = index;
      }
    }
    result.sort((a, b) => a.order.compareTo(b.order));
    return result;
  }

  List<CollectionsMetricEntity> transform(
      {required Map<String, dynamic> items}) {
    return items.entries
        .map((entry) => CollectionsMetricEntity(
              value: getValueType(entry.value),
              type: entry.key,
              title: entry.key,
            ))
        .toList();
  }

  dynamic getValueType(dynamic dataValue) {
    switch (dataValue.runtimeType) {
      case bool:
        return dataValue ?? 0 ? 1 : 0;
      case String:
        return dataValue.toString();
      case num:
      case int:
      case double:
        return dataValue?.toDouble() ?? 0;
      default:
        return -1;
    }
  }
}
