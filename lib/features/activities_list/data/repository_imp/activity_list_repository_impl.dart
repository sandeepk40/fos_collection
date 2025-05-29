import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "../../../common/master_config.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";
import "../../domain/entities/activity_list_entity.dart";
import "../../domain/repositories/activity_list_repository.dart";
import "../datasource/remote/activity_list_api.dart";
import "../model/activity_list_deatils_response_model.dart";

enum ActivityListColumnType {
  activity,
  timestamp,
  nextActionDate,
  undefined,
}

class ActivityListRepositoryImpl extends ActivityListRepository {
  final NetworkConnectivityInfo networkInfo;
  late final ActivityListApi apiProvider;

  ActivityListRepositoryImpl({
    required this.networkInfo,
    ActivityListApi? apiProvider,
  }) {
    this.apiProvider = apiProvider ??
        ActivityListApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<ActivityListEntity>> getActivityListResponse() async {
    try {
      ActivityListDeatilsResponseModel response =
          await apiProvider.getActivityList();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          List<DashboardDataValueEntity> master = getMaster();
          return Result.success(ActivityListEntity(
              headerRows: master,
              dataEntries: getdataEntries(master: master, response: response)));
        case APIStatus.failure:
          ErrorResponse errorResponse = ErrorResponse(
              response.errorCode ?? "", response.errorResponse?.messages ?? []);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Map<String?, List<CollectionsMetricEntity>>? getdataEntries(
      {required ActivityListDeatilsResponseModel response,
      required List<DashboardDataValueEntity> master}) {
    final bodyData = response.data?.map((activity) {
      final map = {
        ActivityList.kActivity: activity.activity,
        ActivityList.kTimestamp: activity.timestamp,
        ActivityList.kNextActionDate: activity.nextActionDate,
      };

      final key = activity.loanAccountNumber;

      final metrics = transform(items: map);

      return MapEntry(key, metrics);
    }).toList();

    return bodyData == null
        ? null
        : Map.fromEntries(
            bodyData.map((entry) {
              final key = entry.key;
              final values = entry.value;
              final result = values
                  .where((metricItem) =>
                      master.any((element) => element.key == metricItem.type))
                  .toList();
              return MapEntry(key, matchToConfigData(result, master));
            }),
          );
  }

  List<DashboardDataValueEntity> getMaster() {
    return ActivityListColumnType.values
        .where((value) => value != ActivityListColumnType.undefined)
        .map((e) {
      var formatType = DashboardItemFormat.string;
      switch (e) {
        case ActivityListColumnType.activity:
        case ActivityListColumnType.timestamp:
        case ActivityListColumnType.nextActionDate:
        case ActivityListColumnType.undefined:
      }
      return DashboardDataValueEntity(
          key: e.name, value: e.name, format: formatType);
    }).toList();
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
              value: entry.value,
              type: entry.key,
              title: entry.key,
            ))
        .toList();
  }
}
